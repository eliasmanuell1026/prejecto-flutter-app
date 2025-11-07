    
    
    class City {

        String name;
        String utc;

        City({required this.name,this.utc="UTC+1"});

    }


    List<City> cities=[

        City(name:"Tokyo", utc: "UTC+9"),
        City(name:"Sydney",utc: "UTC+11"),
        City(name:"LA", utc: "UTC+8"),
        City(name:"NY",utc: "UTC+9"),
        City(name:"London", utc: "UTC+5"),
    ];

    class CitySelection {
      String name;
      String utc;

      CitySelection({required this.name, this.utc = "UTC+1"});
    }
    List<CitySelection> citySelections = [
        CitySelection(name:"Algiers", utc: "UTC+1"),
        CitySelection(name:"Cairo", utc: "UTC+2"),
        CitySelection(name:"Moscow", utc: "UTC+3"),
        CitySelection(name:"Dubai", utc: "UTC+4"),
        CitySelection(name:"Beirut", utc: "UTC+2"),
        CitySelection(name: "Karachi", utc: "UTC+5"),
        CitySelection(name:"Dhaka", utc: "UTC+6"),
        CitySelection(name:"Bangkok", utc: "UTC+7"),
        CitySelection(name:"Jakarta", utc: "UTC+7"),
        CitySelection(name:"Hanoi", utc: "UTC+7"),
    ];
    