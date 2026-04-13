import 'package:flutter/material.dart';
import 'package:flutter_application_6/provider/list_provider.dart';
import 'package:flutter_application_6/provider/theme_provider.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        actions: [
          // IconButton(
          //     onPressed: () {
          //       Provider.of<ThemeProvider>(context, listen: false)
          //           .toggleTheme();

          //     },
          //     icon: Icon(Icons.light_mode))
          Consumer<ThemeProvider>(
            builder: (context, themeProvider, child) {
              return IconButton(
                  onPressed: () {
                    themeProvider.toggleTheme();
                  },
                  icon: Icon(
                    themeProvider.isDark ? Icons.dark_mode : Icons.light_mode,
                    color: themeProvider.isDark ? Colors.yellow : Colors.black,
                  ));
            },
          )
        ],
        title: Text("My Notes"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    TextField(
                      controller: titleController,
                      decoration: InputDecoration(
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10)),
                          hintText: "Enter title"),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    TextField(
                      controller: descController,
                      decoration: InputDecoration(
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10)),
                          hintText: "Enter desc"),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 14),
                      backgroundColor: Colors.blueAccent,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10))),
                  onPressed: () {
                    if (titleController.text.isEmpty ||
                        descController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Please fill all fields")),
                      );
                      return;
                    }
                    Provider.of<ListProvider>(context, listen: false).addItem(
                        titleController.text.toString(),
                        descController.text.toString());
                    titleController.clear();
                    descController.clear();
                  },
                  label: Icon(
                    Icons.add,
                    color: Colors.white,
                  )),
            ),
            SizedBox(
              height: 10,
            ),
            Expanded(child: Consumer<ListProvider>(builder: (
              context,
              provider,
              child,
            ) {
              return provider.items.isEmpty
                  ? Center(
                      child: Text(
                      "No Notes yet 😕 ",
                      style: TextStyle(fontSize: 16),
                    ))
                  : ListView.builder(
                      itemCount: provider.items.length,
                      itemBuilder: (context, index) {
                        return Card(
                          margin: EdgeInsets.symmetric(vertical: 6),
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Colors.blueAccent,
                              child: Text(
                                provider.items[index]["title"][0].toUpperCase(),
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                            title: Text(
                              provider.items[index]["title"],
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(provider.items[index]["desc"]),
                            trailing: IconButton(
                                onPressed: () {
                                  provider.deleteItem(index);
                                },
                                icon: Icon(
                                  Icons.delete_outline_outlined,
                                  color: Colors.redAccent,
                                )),
                          ),
                        );
                      });
            }))
          ],
        ),
      ),
    );
  }
}
