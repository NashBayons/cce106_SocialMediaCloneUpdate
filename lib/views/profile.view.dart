import 'package:flutter/material.dart';
import 'package:socialmedia_clone/models/usercomment.dart';
import 'package:socialmedia_clone/models/userdata.dart';
import 'package:socialmedia_clone/models/userpost.dart';

class ProfileView extends StatefulWidget {
  final Userpost userPost;

  const ProfileView({super.key, required this.userPost});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final Userdata userData = Userdata();
  final TextEditingController _commentController = TextEditingController();

  var nametxtStyle = const TextStyle(fontSize: 18, fontWeight: FontWeight.bold);
  var boldtxtStyle = const TextStyle(fontWeight: FontWeight.bold);
  var boldtxtStyle1 = const TextStyle(fontWeight: FontWeight.bold, fontSize: 16);

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void addComment(String text) {
    if (text.trim().isEmpty) return;

    final newComment = Usercomment(
      commenterName: "Nathaniel",
      commenterContent: text,
      commenterImg: "assets/hallow.jpg",
      commenterTime: "Just now",
    );

    setState(() {
      userData.commentList.add(newComment);
    });

    _commentController.clear();
  }

  Widget commentBtn(Usercomment userComment) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text(userComment.commenterTime),
            const SizedBox(width: 15),
            const Text('Like'),
            const SizedBox(width: 15),
            const Text('Reply')
          ],
        ),
      );

  Widget commentDesc(Usercomment userComment) => Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(userComment.commenterName, style: boldtxtStyle),
            const SizedBox(height: 5),
            Row(children: [Text(userComment.commenterContent)]),
          ],
        ),
      );

  Widget commentSpace(Usercomment userComment) => Container(
        decoration: const BoxDecoration(
          color: Color.fromARGB(35, 158, 158, 158),
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
        child: commentDesc(userComment),
      );

  Widget commenterPic(Usercomment userComment) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: CircleAvatar(
            backgroundImage: AssetImage(userComment.commenterImg), radius: 20),
      );

  Widget usercommenterLine(Userpost userPost, Usercomment userComment) => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          commenterPic(userComment),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [commentSpace(userComment), commentBtn(userComment)],
          )
        ],
      );

  Widget userpostdetails(Usercomment userComment) => Column(
        children: [
          const SizedBox(height: 15),
          usercommenterLine(widget.userPost, userComment),
        ],
      );

  Widget commenters(Userpost userPost) => Column(
        children: [
          const Divider(color: Colors.grey),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [Text(userPost.numshare, style: boldtxtStyle)],
            ),
          ),
          const SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [
                Text('All comments', style: boldtxtStyle1),
                const Icon(Icons.arrow_drop_down),
              ],
            ),
          ),
        ],
      );

  Widget buttons(Userpost userPost) => Column(
        children: [
          const Divider(color: Colors.grey),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton.icon(
                  style: TextButton.styleFrom(
                    foregroundColor:
                        userPost.isLiked ? Colors.grey : Colors.blue,
                  ),
                  onPressed: () {},
                  icon: const Icon(Icons.thumb_up, size: 20),
                  label: const Text('Like'),
                ),
                TextButton.icon(
                  style: TextButton.styleFrom(foregroundColor: Colors.grey),
                  onPressed: () {},
                  icon: const Icon(Icons.chat_bubble, size: 20),
                  label: const Text('Comment'),
                ),
                TextButton.icon(
                  style: TextButton.styleFrom(foregroundColor: Colors.grey),
                  onPressed: () {},
                  icon: const Icon(Icons.share, size: 20),
                  label: const Text(''),
                ),
              ],
            ),
          ),
          const Divider(color: Colors.grey),
        ],
      );

  Widget userLine(Userpost userPost) => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: CircleAvatar(
              backgroundImage: AssetImage(userPost.userimg),
              radius: 20,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(userPost.username, style: nametxtStyle),
              const SizedBox(height: 5),
              Row(
                children: [
                  Text(userPost.time),
                  const Text('.'),
                  const Icon(Icons.group, size: 15, color: Colors.grey),
                ],
              )
            ],
          )
        ],
      );

  Widget postimage(Userpost userPost) => Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            Row(children: [Text(userPost.postcontent)]),
            const SizedBox(height: 15),
            Container(
              height: 350,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(userPost.postimg),
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ],
        ),
      );

  Widget addCommentField() => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Row(
          children: [
            const CircleAvatar(
              backgroundImage: AssetImage("assets/hallow.jpg"),
              radius: 18,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: _commentController,
                decoration: InputDecoration(
                  hintText: "Write a comment...",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.send, color: Colors.blue),
              onPressed: () => addComment(_commentController.text),
            ),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        bottomOpacity: 0.0,
        elevation: 0.0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back, color: Colors.grey),
        ),
      ),
      body: ListView(
        shrinkWrap: true,
        children: [
          userLine(widget.userPost),
          postimage(widget.userPost),
          buttons(widget.userPost),
          commenters(widget.userPost),
          ListView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: userData.commentList
                .map((userComment) => userpostdetails(userComment))
                .toList(),
          ),
          const SizedBox(height: 10),
          addCommentField(), 
        ],
      ),
    );
  }
}
