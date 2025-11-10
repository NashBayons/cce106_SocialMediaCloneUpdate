import 'package:socialmedia_clone/models/account.dart';
import 'package:socialmedia_clone/models/friend.dart';
import 'package:socialmedia_clone/models/usercomment.dart';
import 'package:socialmedia_clone/models/userpost.dart';

class Userdata{
  List<Userpost> userList =[
    Userpost(
      userimg: 'assets/ginbak.jpg',
      username: 'Ginbak',
      time: '2 hrs ago',
      postcontent: 'Hahahaha',
      postimg: 'assets/ginbakpunch.jpg',
      numcomments: '3k',
      numshare: '1.3k',
      isLiked: false,
    ),

    Userpost(
      userimg: 'assets/Jachi.jpg',
      username: 'Jachi',
      time: '3 hrs ago',
      postcontent: 'Worthy opponent!',
      postimg: 'assets/wormevolve.jpg',
      numcomments: '2.3k',
      numshare: '4.3k',
      isLiked: false,
    ),

    Userpost(
      userimg: 'assets/garou.jpg',
      username: 'Garou',
      time: '4 hrs ago',
      postcontent: 'Drip Check for today.',
      postimg: 'assets/garoudrip.jpg',
      numcomments: '8k',
      numshare: '2k',
      isLiked: false,
    ),


  ];
  List <Friend> friendList =[

    Friend(img: 'assets/ginbak.jpg', name: 'Ginbak'),
    Friend(img: 'assets/Jachi.jpg', name: 'Jachi'),
    Friend(img: 'assets/loki.jpg', name: 'Loki'),
    Friend(img: 'assets/flashyflash.jpg', name: 'Flashy'),
    Friend(img: 'assets/garou.jpg', name: 'Garou'),
    Friend(img: 'assets/netero.jpg', name: 'Netero')
  ];

  List <Usercomment> commentList= [
    Usercomment(commenterImg: 'assets/netero.jpg',
                commenterName: 'Netero', 
                commenterTime: '4 hrs', 
                commenterContent: 'HAHAHHAHA aray ko'),
    Usercomment(commenterImg: 'assets/loki.jpg',
                commenterName: 'Loki', 
                commenterTime: '5 hrs', 
                commenterContent: 'send location erp'),
    Usercomment(commenterImg: 'assets/flashyflash.jpg',
                commenterName: 'Flashy', 
                commenterTime: '6 hrs', 
                commenterContent: '???')
  ];

  Account MyUserAccount = Account(
    name: 'Nathaniel Bayona', 
    email: 'n.bayona.544731@umindanao.edu.ph', 
    img: 'assets/hallow.jpg', 
    numFollowers: '660k', 
    numPosts: '24', 
    numFollowing: '12', 
    numFriends: '286'
  );
}