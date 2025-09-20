// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:to_do_list_app/todo_database.dart';
import 'taaskcarddaramodel.dart';

class ToDoUi extends StatefulWidget {
  const ToDoUi({super.key});

  @override
  State createState() => _ToDoUiState();
}

class _ToDoUiState extends State {
  List cardList = [];
  List cardColor = [
    Color.fromRGBO(250, 232, 232, 1.0),
    Color.fromRGBO(232, 237, 250, 1.0),
    Color.fromRGBO(250, 249, 232, 1.0),
    Color.fromRGBO(250, 232, 250, 1.0),
  ];

  TextEditingController titlecontroller = TextEditingController();
  TextEditingController descriptioncontroller = TextEditingController();
  TextEditingController datecontroller = TextEditingController();

  @override
  void initState() {
    super.initState();
    getData();
  }

  void getData() async {
    List<Map> cardData = await TodoDatabase().getTodoItem();
    for (var element in cardData) {
      cardList.add(
        CardData(
          title: element['title'],
          description: element['description'],
          date: element['date'],
          id: element['id'],
        ),
      );
    }
    setState(() {});
  }

  submit(edit, [CardData? obj]) {
    if (titlecontroller.text.isNotEmpty &&
        descriptioncontroller.text.isNotEmpty &&
        datecontroller.text.isNotEmpty) {
      if (edit) {
        obj!.title = titlecontroller.text;
        obj.description = descriptioncontroller.text;
        obj.date = datecontroller.text;

        Map<String, dynamic> mapObj = {
          'title': titlecontroller.text,
          'description': descriptioncontroller.text,
          'date': datecontroller.text,
          'id': obj.id,
        };

        TodoDatabase().updateTodoItem(mapObj);
      } else {
        cardList.add(
          CardData(
            title: titlecontroller.text,
            description: descriptioncontroller.text,
            date: datecontroller.text,
          ),
        );
        Map<String, dynamic> mapObj = {
          'title': titlecontroller.text,
          'description': descriptioncontroller.text,
          'date': datecontroller.text,
        };
        TodoDatabase().insertTodoItem(mapObj);
      }
      setState(() {});
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Color.fromRGBO(2, 167, 177, 1.0),
          content: Text(
            "Please fill the details\nto add to task list!!",
            style: GoogleFonts.inter(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ),
      );
    }
    Navigator.of(context).pop();
  }

  void clearBtmSheet() {
    titlecontroller.clear();
    descriptioncontroller.clear();
    datecontroller.clear();
  }

  void showBtmSheet(bool edit, [CardData? obj]) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'To-Do-List',
                    style: GoogleFonts.quicksand(
                      color: Colors.black,
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Text(
                'Title',
                style: GoogleFonts.quicksand(
                  color: Color.fromRGBO(2, 167, 177, 1.0),
                  fontSize: 15,
                ),
              ),
              TextField(
                controller: titlecontroller,
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Color.fromRGBO(0, 139, 148, 1.0),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  hintText: 'Enter Title',
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Description',
                style: GoogleFonts.quicksand(
                  color: Color.fromRGBO(2, 167, 177, 1.0),
                  fontSize: 15,
                ),
              ),
              TextField(
                controller: descriptioncontroller,
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Color.fromRGBO(0, 139, 148, 1.0),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  hintText: 'Enter Description',
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Date',
                style: GoogleFonts.quicksand(
                  color: Color.fromRGBO(2, 167, 177, 1.0),
                  fontSize: 15,
                ),
              ),
              TextField(
                controller: datecontroller,
                decoration: InputDecoration(
                  suffixIcon: Icon(
                    Icons.calendar_month_outlined,
                    color: Colors.black,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Color.fromRGBO(0, 139, 148, 1.0),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  hintText: 'Enter Date',
                ),
                onTap: () async {
                  DateTime? pickedDate = await showDatePicker(
                    context: context,
                    firstDate: DateTime(2025),
                    lastDate: DateTime(2026),
                  );
                  datecontroller.text = DateFormat.yMMMd().format(pickedDate!);
                },
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        Color.fromRGBO(2, 167, 177, 1.0),
                      ),
                    ),
                    onPressed: () {
                      if (edit) {
                        submit(edit, obj);
                      } else {
                        submit(false);
                      }
                    },
                    child: Text(
                      "Submit",
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget taskCard(int index) {
    return Container(
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: cardColor[index % cardColor.length],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                height: 70,
                width: 70,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color.fromRGBO(255, 255, 255, 2.0),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset('assets/todo_img.jpeg', fit: BoxFit.cover),
                ),
              ),
              SizedBox(width: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    cardList[index].title,
                    style: GoogleFonts.quicksand(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    cardList[index].description,
                    style: GoogleFonts.quicksand(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Text(
                cardList[index].date,
                style: GoogleFonts.quicksand(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Color.fromRGBO(132, 132, 132, 1.0),
                ),
              ),
              Spacer(),
              GestureDetector(
                onTap: () {
                  titlecontroller.text = cardList[index].title;
                  descriptioncontroller.text = cardList[index].description;
                  datecontroller.text = cardList[index].date;
                  showBtmSheet(true, cardList[index]);
                },
                child: Icon(
                  Icons.edit,
                  color: Color.fromRGBO(2, 167, 177, 1.0),
                ),
              ),
              SizedBox(width: 10),
              GestureDetector(
                onTap: () {
                  int id = cardList[index].id;
                  cardList.removeAt(index);
                  TodoDatabase().deleteTodoItem(id);
                  setState(() {});
                },
                child: Icon(
                  Icons.delete_outline_outlined,
                  color: Color.fromRGBO(2, 167, 177, 1.0),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Container(
          margin: EdgeInsets.all(5),
          height: 70,
          width: 70,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: SvgPicture.asset("assets/todo_logo.svg", fit: BoxFit.cover),
          ),
        ),
        title: Text(
          "To-Do-List",
          style: GoogleFonts.quicksand(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 26,
          ),
        ),
        backgroundColor: Color.fromRGBO(2, 167, 177, 1),
      ),
      body: ListView.builder(
        itemCount: cardList.length,
        itemBuilder: (context, index) {
          return taskCard(index);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          clearBtmSheet();
          showBtmSheet(false);
        },
        backgroundColor: Color.fromRGBO(2, 167, 177, 1.0),
        child: Icon(Icons.add, color: Colors.white, size: 40),
      ),
    );
  }
}
