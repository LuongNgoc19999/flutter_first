import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      //app
      theme: ThemeData(fontFamily: 'Times New Roman'),
      home: SafeArea(
        //căn trên dưới để ko bị sát
        child: Scaffold(
          appBar: AppBar(backgroundColor: Colors.red, title: Text("AppBar")),
          body: Center(child: MyStateLess(isLoading: false)),
        ), //màn hình
      ),
      debugShowCheckedModeBanner: false,
    ),
  );
}

/**
 * giá trị ko đổi suốt xòng đời
 */
class MyStateLess extends StatelessWidget {
  final bool isLoading;

  const MyStateLess({super.key, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircularProgressIndicator(),
        Card(
          margin: EdgeInsets.all(20),
          color: Colors.purple,
          child: Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              "Luong Huu Ngoc",
              textDirection: TextDirection.ltr,
              //hướng của chữ(trái sang phải hoặc ngược lại)
              textAlign: TextAlign.justify,
              //căn lề (căn đều)
              maxLines: 3,
              overflow: TextOverflow.clip,
              //chỉ hiển thi trong khung bao bên ngoài
              style: TextStyle(
                color: Colors.pink,
                // backgroundColor: Colors.grey,
                fontSize: 30,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
                // fontFamily: 'InterBold',
                wordSpacing: 20,
                decoration: TextDecoration.underline, // gạch chân dưới
              ),
            ),
          ),
        ),
        Container(
          // color: Colors.blue,
          decoration: BoxDecoration(
            color: Colors.blue,
            shape: BoxShape.rectangle,
            border: Border.all(width: 2, color: Colors.orange),
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          width: 200,
          height: 100,
          transform: Matrix4.rotationZ(0.2),
          alignment: Alignment.bottomLeft,
          margin: EdgeInsets.all(24),
          child: TextButton(
            onPressed: () {}, // nếu null thì là disable
            style: TextButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.purple,
              minimumSize: Size(120, 60),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(40),
              ),
              elevation: 20,
              shadowColor: Colors.blue.withOpacity(0.5),
              side: BorderSide(width: 2, color: Colors.deepOrange),
              disabledBackgroundColor: Colors.grey,
              disabledForegroundColor: Colors.white,
            ),
            child: Text("TextButton"),
          ),
        ),
        Container(
          margin: EdgeInsets.all(24),
          child: TextButton.icon(
            onPressed: () {}, // nếu null thì là disable
            icon: Icon(Icons.add),
            label: Text("TextButton Icon"),
          ),
        ),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(text: "Luong"),
              TextSpan(
                text: "Huu",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              TextSpan(text: "Ngoc"),
            ],
          ),
        ),
        ElevatedButton(
          onPressed: () {}, // nếu null thì là disable
          style: TextButton.styleFrom(
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
            minimumSize: Size(240, 60),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 10,
            shadowColor: Colors.purple.withOpacity(0.5),
            side: BorderSide(width: 2, color: Colors.red),
            disabledBackgroundColor: Colors.grey,
            disabledForegroundColor: Colors.white,
          ),
          child: Text("ElevatedButton"),
        ),
        ElevatedButton.icon(
          onPressed: () {}, // nếu null thì là disable
          icon: Icon(Icons.read_more),
          label: Text("ElevatedButton Icon"),
        ),
        OutlinedButton(
          onPressed: () {}, // nếu null thì là disable
          child: Text("OutlinedButton"),
        ),
        OutlinedButton.icon(
          onPressed: () {}, // nếu null thì là disable
          icon: Icon(Icons.read_more),
          label: Text("OutlinedButton Icon"),
        ),
        Row(
          children: [
            Expanded(flex: 3, child: Container(color: Colors.blue, height: 50)),
            Expanded(
              flex: 1,
              child: Container(color: Colors.green, height: 50),
            ),
            Expanded(flex: 2, child: Container(color: Colors.red, height: 50)),
          ],
        ),
        Container(
          width: double.infinity,
          height: 100,
          color: Colors.orange,
          child: Stack(
            fit: StackFit.loose,
            clipBehavior: Clip.none,
            // fit: StackFit.expand,
            // alignment: Alignment.center,
            // textDirection: TextDirection.rtl,
            children: [
              Container(width: 200, height: 100, color: Colors.deepPurple),
              Positioned(
                left: 10,
                top: 10,
                bottom: 10,
                child: Container(width: 50, height: 0, color: Colors.purple),
              ),
              Positioned(
                right: 100,
                top: 10,
                child: Container(width: 50, height: 200, color: Colors.purple),
              ),
              Align(
                alignment: Alignment.bottomRight,
                child: Container(width: 50, height: 50, color: Colors.pink),
              ),
            ],
          ),
        ),
      ],
    );
    return isLoading
        ? CircularProgressIndicator()
        : Text(
            "Luong Huu Ngoc",
            textDirection: TextDirection.ltr,
            //hướng của chữ(trái sang phải hoặc ngược lại)
            textAlign: TextAlign.justify,
            //căn lề (căn đều)
            maxLines: 3,
            overflow: TextOverflow.clip,
            //chỉ hiển thi trong khung bao bên ngoài
            style: TextStyle(
              color: Colors.pink,
              backgroundColor: Colors.grey,
              fontSize: 30,
              fontWeight: FontWeight.bold,
              fontStyle: FontStyle.italic,
              // fontFamily: 'InterBold',
              wordSpacing: 20,
              decoration: TextDecoration.underline, // gạch chân dưới
            ),
          );
  }
}

/**
 * có thể thay đổi trạng thái
 */
class MyStateFull extends StatefulWidget {
  final bool isLoading;

  const MyStateFull({super.key, required this.isLoading});

  @override
  State<MyStateFull> createState() => _MyStateFullState();
}

class _MyStateFullState extends State<MyStateFull> {
  late bool localLoading;

  @override
  void initState() {
    super.initState();
    localLoading = widget.isLoading;
  }

  @override
  Widget build(BuildContext context) {
    return localLoading
        ? CircularProgressIndicator()
        : FloatingActionButton(onPressed: onClickButton);
  }

  void onClickButton() {
    setState(() {
      localLoading = true;
    });
  }
}
