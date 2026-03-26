import 'package:fluentui_icons/fluentui_icons.dart';
import 'package:flutter/material.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {

final appScreens = [
  const Center(child: Text("Home")),
  Center(child: const Text("Search")),
  Center(child: const Text("Tickets")),
  Center(child: const Text("Profile"))
];

int selectedIndex = 0;
void _onItemTapped(int index){
  setState(() {
    selectedIndex = index;
  });
  
   

}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
          //backgroundColor: Colors.red,
          title:Text("My tickets"),
        ),
        body: appScreens[selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: _onItemTapped,
          selectedItemColor: Colors.blueGrey,
          unselectedItemColor: const Color(0xFF526400),
          showSelectedLabels: false,
          items: [
          BottomNavigationBarItem(icon:Icon(FluentSystemIcons.ic_fluent_home_regular),
              activeIcon: Icon(FluentSystemIcons.ic_fluent_home_filled),
          label: "Home"),

           BottomNavigationBarItem(icon:Icon(FluentSystemIcons.ic_fluent_search_regular),
              activeIcon: Icon(FluentSystemIcons.ic_fluent_search_filled),
          label: "Search"),

           BottomNavigationBarItem(icon:Icon(FluentSystemIcons.ic_fluent_ticket_regular),
              activeIcon: Icon(FluentSystemIcons.ic_fluent_ticket_filled),
          label: "Ticket"),

           BottomNavigationBarItem(icon:Icon(FluentSystemIcons.ic_fluent_person_regular),
              activeIcon: Icon(FluentSystemIcons.ic_fluent_person_filled),
          label: "Profile"),

        ],
        ),

    );
  }
}