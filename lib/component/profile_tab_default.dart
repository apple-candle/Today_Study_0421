import 'package:flutter/material.dart';

class ProfileTabDefault extends StatelessWidget {
  const ProfileTabDefault({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [

        ],
      )
    );
  }

  Widget _buildTabBar(){
    return TabBar(
      tabs: [
        Tab(icon: Icon(Icons.directions_car),),
        Tab(icon: Icon(Icons.directions_transit),),
      ],
    );
  }

  Widget _buildTabBarView(){
    return TabBarView(
      children: [
        GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemCount: 42,
          itemBuilder: (context, index){
            return Image.network('https://picsum.photos/id/${index + 1}/200/200');
          }
        ),
        Container(color: Colors.amber,)
      ]
    );
  }
}