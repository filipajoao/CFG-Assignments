//arrays of each profile 
const person1 = ["Marie", 1.60, 25, "London"];
const person2 = ["Sophie", 1.79, 47, "Manchester"];
const person3 = ["Anna", 1.91, 29, "London"];
const person4 = ["Vanessa", 1.87, 31, "Manchester"];

//created a nested array to make it easier to go through them 
const people = [person1, person2, person3, person4]; 




 
function myFunction() {
 
 //gets the user selection
 const heightChoice = document.getElementById("height").value;
 const ageChoice = document.getElementById("age").value;
 const locChoice = document.getElementById("loc").value;
 let matchFound = false;
 for (let i = 0; i < people.length; i++) { 

let heightMatch = false;
let ageMatch = false;
let locationMatch = false;


  //console.log (people[i][1]);
 if(heightChoice == "tall" && people[i][1] >= 1.80 )  {
      heightMatch = true ;
    
    }
else if (heightChoice == "short" && people[i][1] < 1.80) {
        heightMatch = true ;
}

 if (ageChoice == "young" && people[i][2]  >= 20  && people[i][2] <=39 )  {
      ageMatch = true;
    }
else if (ageChoice == "old" && people[i][2] >= 40 && people[i][2] <=59) {
        ageMatch = true;
}



 if(locChoice == "mcr" && people[i][3] == "Manchester" )  {
       locationMatch = true;
    }
else if (locChoice == "ldn" && people[i][3] == "London") {
         locationMatch = true;
}
 

if (heightMatch==true && ageMatch==true && locationMatch==true) {
    matchFound = true;
    document.getElementById("match").style.color = "black";
    document.getElementById("match").style.display = "block";
    document.getElementById("match").innerHTML = "We found someone for you: " + people[i][0]; 
}


}

 if (matchFound == false) {   
    document.getElementById("match").innerHTML =  "Sorry, no matches were found"; 
    document.getElementById("match").style.color = "red";
}

}



