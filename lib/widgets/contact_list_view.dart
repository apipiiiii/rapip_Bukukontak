import 'dart:async';
import 'package:flutter/material.dart';
import '../data/contact_store.dart';

class ContactListView extends StatefulWidget {
  const ContactListView({super.key});

  @override
  State<ContactListView> createState() => _ContactListViewState();
}

class _ContactListViewState extends State<ContactListView> {
  final StreamController<String> _searchController = StreamController<String>();

  @override
  void dispose() {
    _searchController.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: TextField(
            decoration: const InputDecoration(
              labelText: 'Cari Kontak / Kategori...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            onChanged: (text) => _searchController.add(text),
          ),
        ),
        Expanded(
          child: StreamBuilder<String>(
            stream: _searchController.stream,
            initialData: '',
            builder: (context, snapshot) {
              final query = snapshot.data?.toLowerCase() ?? '';

              return ValueListenableBuilder<int>(
                valueListenable: ContactStore.instance.version,
                builder: (context, _, _) {
                  final filteredContacts = ContactStore.instance.contacts.where((c) {
                    final nameMatch = c.name.toLowerCase().contains(query);
                    final categoryMatch = (c.category ?? '').toLowerCase().contains(query);
                    return nameMatch || categoryMatch;
                  }).toList();

                  if (filteredContacts.isEmpty) {
                    return const Center(
                      child: Text('Kontak tidak ditemukan.'),
                    );
                  }

                  return ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    itemCount: filteredContacts.length,
                    separatorBuilder: (_, _) => const Divider(),
                    itemBuilder: (context, index) {
                      final contact = filteredContacts[index];
                      return ListTile(
                        leading: CircleAvatar(
                          child: Text(
                            contact.name.isNotEmpty
                                ? contact.name[0].toUpperCase()
                                : '?',
                          ),
                        ),
                        title: Text(contact.name),
                        subtitle: Text(
                          '${contact.email}\n${contact.phone}\nKategori: ${contact.category ?? "Tanpa kategori"}',
                        ),
                        isThreeLine: true,
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}