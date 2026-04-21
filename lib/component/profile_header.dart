import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 20,),
        _buildHeaderAvatar(),
        SizedBox(width: 20,),
        _buildHeaderProfile()
      ],
    );
  }
}

Widget _buildHeaderAvatar(){
  return Container(
    child: CircleAvatar(
      backgroundImage: AssetImage('assets/DSC_0001.jpg'),
    ),
  );
}

Widget _buildHeaderProfile(){
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        'James Dean',
        style: TextStyle(
          fontSize: 25,
          fontWeight: FontWeight.w700,
        ),
      ),
      Text(
        '프로그래머/작가/강사',
        style: TextStyle(
          fontSize: 20,
        ),
      ),
      Text(
        'Green Factory',
        style: TextStyle(
          fontSize: 15,
        ),
      )
    ]
  );
}