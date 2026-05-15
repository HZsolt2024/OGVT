extends Node

var droneControll = true

var kerdes:Array[String] = ["Mely érzékszervek a legfontosabbak drón reptetése közben?","Mely tényezők befolyásolják károsan az drón-kezelő képességeit?",
"Mennyi repülési időt biztosít egy jó minőségű fedélzeti akkumulátor?", "Mit jelent a drónoknál használt „RTH” rövidítés?",
"Mi a teendő, ha repülés közben púposodni kezd a LiPo akkumulátor?", "Melyik alkatrész felelős a drón stabilitásáért és az egyensúly megtartásáért repülés közben?"]
var valasz1:Array[String] = ["A fül mint a hallás és az orr mint a szaglás érzékszerve. ","Az időjárás.",
"Kb. 7-8 órányit.", "Real Time Hover", "Azonnal abba kell hagyni a használatát és tűzbiztos helyre tenni.", "Gimbal"]
var valasz2:Array[String] = ["A szem mint a látás és a kéz mint a tapintás érzékszerve. ","Az étkezési szokások.",
"Kb. 5-10 percnyit.", "Return To Home", "Le kell hűteni a fagyasztóban, majd tovább használható.", "GPS modul"]
var valasz3:Array[String] = ["A nyelv mint az ízlelés és az orr mint a szaglás érzékszerve.","A stressz, a fáradtság és a gyógyszeres befolyásoltság.",
"Kb. 15-25 percnyit.", "Rapid Turbo High", "Szét kell szúrni egy tűvel, hogy távozzon a felesleges gáz.", "Giroszkóp"]
var correct:Array[int] = [2, 3, 3, 2, 1, 1]


var index:int = 1
