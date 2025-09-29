import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  // Dummy topic tags
  final List<String> _tags = ["Faith", "Wellbeing", "Parenting", "Career", "Community"];
  String _selectedTag = "Faith";

  // Dummy posts (later replace with Firestore query)
  final List<Map<String, String>> _posts = [
    {"title": "Balancing Faith & Work", "tag": "Faith"},
    {"title": "Healthy Morning Routine", "tag": "Wellbeing"},
    {"title": "Tips for New Parents", "tag": "Parenting"},
    {"title": "Building a Career in Tech", "tag": "Career"},
    {"title": "Helping Local Communities", "tag": "Community"},
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Filter posts by search text + selected tag
    final filteredPosts = _posts.where((post) {
      final matchesTag = post["tag"] == _selectedTag;
      final matchesSearch = post["title"]!
          .toLowerCase()
          .contains(_searchController.text.toLowerCase());
      return matchesTag && matchesSearch;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: const Text(
          "Search",
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: "Search posts...",
                prefixIcon: const Icon(Icons.search, color: Colors.purple),
                filled: true,
                fillColor: Colors.purple.shade50,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // Tag filter chips
          SizedBox(
            height: 50,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              scrollDirection: Axis.horizontal,
              itemCount: _tags.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final tag = _tags[index];
                final isSelected = _selectedTag == tag;
                return ChoiceChip(
                  label: Text(tag),
                  selected: isSelected,
                  onSelected: (_) {
                    setState(() {
                      _selectedTag = tag;
                    });
                  },
                  selectedColor: Colors.purple,
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : Colors.purple,
                  ),
                  backgroundColor: Colors.purple.shade50,
                );
              },
            ),
          ),

          const SizedBox(height: 10),

          // Search results
          Expanded(
            child: filteredPosts.isEmpty
                ? const Center(
                    child: Text(
                      "No results found 😔",
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: filteredPosts.length,
                    itemBuilder: (context, index) {
                      final post = filteredPosts[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 2,
                        child: ListTile(
                          title: Text(
                            post["title"]!,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          subtitle: Text(
                            post["tag"]!,
                            style: const TextStyle(color: Colors.purple),
                          ),
                          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                          onTap: () {
                            // TODO: Navigate to Post Detail
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
