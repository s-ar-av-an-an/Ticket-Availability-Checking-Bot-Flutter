import 'dart:convert';
import 'package:html/parser.dart' as parser; 
import 'package:http/http.dart' as http;
import 'package:format/format.dart' as ws;

//variables
var master_date_class = 'DatesMobile_datesMonthWrap__PqVRz';
var master_movie_class = 'CinemaDetailsV2_runningMovieList__yp0bq CinemaDetailsV2_cinMwebSpacing__TEEia';
var sub_movie_class = 'MovieSessionsListing_movieDetailsDivHeading__5ARu1';
var month_ = 'DatesMobile_monthLabel__8mx9U';
var movie_date = 'DatesMobile_movieDateText__w8FxI';
var sessions = 'MovieSessionsListing_col2__4GGXs';
var green_col = 'greenCol MovieSessionsListing_time__lMGDL';
var yellow_col = 'yellowCol MovieSessionsListing_time__lMGDL';
var master_session_class = 'MovieSessionsListing_col2__4GGXs';
var sub_session_class = 'MovieSessionsListing_timeblock__S_Z44';
var city_wise_mov_class = 'SeoContent_seoContent__BE7Gi';
var upcoming_movies_master = 'UpcomingMovie_movieDetailsWrap__4C0QY';
var theater_class = 'CinemaListItem_itemDetails__EVrkR';
var city_master_class = 'DesktopMovieCitySelector_allCities___XNkq';

// gets all the available cities
Future<List<String>> getAllCities () async{
    final result = await http.get(Uri.parse('https://ticketnew.com/'),headers:{'user-agent':'curl/7.77.0'});
    if (result.statusCode == 200){
      try{
            var document = parser.parse(result.body);
            var html_text = (document.getElementById('__NEXT_DATA__')?.text).toString();
            var jsobj = jsonDecode(html_text)['props']['pageProps']['initialState']['movies'][
          'movieCities']['cities'];
            var movies = <String>[];
            for (var element in jsobj) {
              movies.add(element['areaName']);
            }
            movies.sort((a,b) {return a.compareTo(b);});
            return movies;
      }
      catch(e){
        print(e);
        return [];
      }
    }
    return [];
}

// get all movies in a given city
Future<List<String>> getAllMovies(String city)async{
  http.Client client = http.Client();
  final results = await Future.wait([client.get(Uri.parse('https://ticketnew.com/movies/{}'.format(city))),client.get(Uri.parse('https://ticketnew.com/movies/upcoming-movies?city={}'.format(city)))]);
  if (results[0].statusCode == 200 && results[1].statusCode == 200){
    try{
      var document1 = parser.parse(results[0].body);// DOM for running movies
      var document2 = parser.parse(results[1].body);// DOM for upcoming movies

      var movies = document1.getElementsByClassName(city_wise_mov_class)[0].getElementsByTagName('p')[0].text.replaceAll('|', ' ').split('  ');
      var temp = document2.getElementsByClassName(upcoming_movies_master);
      for(var element in temp){
        movies.add(element.getElementsByTagName('h3')[0].text);
      }
      return movies;
    }
    catch(e){
      print('Error');
    }
  }
  return [];
}

// gets all available theaters in a given city
Future<Map> getAllTheaters(String city)async{
  final result = await Future.wait([http.get(Uri.parse('https://ticketnew.com/movies/{}/cinema-halls-and-movie-theatre'.format(city)))]);
  if (result[0].statusCode == 200){
    try{
      var document = parser.parse(result[0].body);
      var temp = document.getElementsByClassName(theater_class);
      var theaters = new Map();
      for(var element in temp){
        var link = element.getElementsByTagName('a')[0].outerHtml.split('href')[1].split('"')[1];
        theaters[element.getElementsByTagName('h2')[0].text] = link;
      }
      return theaters;
    }
    catch(e){
      print('Error'); 
    }
  }
  return {};
}

// Returns true if bookings are open on a particular day
Future<bool> checkStatus(String link,String date,String mov)async{
  final request = await http.get(Uri.parse('http://www.ticketnew.com'+link+'?fromdate={}'.format(date)));
  if (request.statusCode == 200){
    try{
      var document = parser.parse(request.body);
      if (document.getElementsByClassName('noMFound').isEmpty){
        // Fetch movies running in given theater
        var movies = <String>[];
        for (var x in document.getElementsByClassName(sub_movie_class)){
          movies.add(x.text);
        }
        if (movies.contains(mov)){
          return true;
        }
        return false;
      }
    }
    catch(e){
      print('Error in checking status');
      return false;
    }
  }
  return false;
}
