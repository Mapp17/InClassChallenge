import 'package:flutter/material.dart';

class AddCustomItems extends StatefulWidget {
  const AddCustomItems({super.key});

  @override
  State<AddCustomItems> createState() => _AddCustomItemsState();
}

class _AddCustomItemsState extends State<AddCustomItems> {
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();
  final TextEditingController _itemName = TextEditingController();
  final TextEditingController _quality = TextEditingController();
  final TextEditingController _price = TextEditingController();

  int? totalVolume;

  @override
  void initState() {
    super.initState();
    _quality.addListener(_updateVolume);
    _price.addListener(_updateVolume);
  }

  void _updateVolume(){
    int? quality = int.tryParse(_quality.text);
    int? price = int.tryParse(_price.text);

    if(quality != null && price != null) {
      setState(() {
        totalVolume = (quality / price).toInt();
      });
    }
    else
      {
         setState(() {
           totalVolume = null;
         });
      }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown[250],
      appBar: AppBar(
        title: Text("Add Custom Item"),
      ),

      body: Padding(
          padding: const EdgeInsets.all(16),
        child: Form(
          key: _globalKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _itemName,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  label: Text("Item Name"),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty ) {
                    return 'The value cannot be null';
                  }
                  if(value.length < 3 || value.length > 50)
                    {
                       return "the value cannot be lower than 3 or higher than 50";
                    }
                  return null;
                },
              ),
              TextFormField(
                controller: _quality,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  label: Text("Quality"),
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty ) {
                    return 'The value cannot be null';
                  }
                  final quality = int.tryParse(value);
                  if(quality! <= 0) return "quality my be a whole number";
                  return null;
                },
              ),
              TextFormField(
                controller: _price,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  label: Text("Price"),
                ),


                validator: (value) {
                  if (value == null || value.trim().isEmpty ) {
                    return 'The value cannot be null';
                  }
                  final quality = int.tryParse(value);
                  if(quality! > 0 ) return "Value must be bigger than 0";
                  if(quality! < 0 ) return "Value cannot be less than 0 (negative)";
                  return null;
                },
              )
            ],
          ),
        ),
      )
    );
  }
}
