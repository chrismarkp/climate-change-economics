use "D:\Middlebury\Classes\ECON Major\Climate Change Econ\Final Project\both-rounds-clean-updated.dta", clear

* Verify by checking the number of observations
count
	
* Making variable for worried climate responses
gen worried_climate_num = .
replace worried_climate_num = 1 if worried_climate == "Not at all worried"
replace worried_climate_num = 2 if worried_climate == "Not very worried"
replace worried_climate_num = 3 if worried_climate == "Somewhat worried"
replace worried_climate_num = 4 if worried_climate == "Very worried"

* Creating dummy variable for female
gen female = (gender == "Female") 

* Regressions for vote spillover
regress votespillover worried_climate_num, robust
outreg2 using vote_spillover, replace excel

regress votespillover worried_climate_num age, robust
outreg2 using vote_spillover, append excel

regress votespillover worried_climate_num age female, robust
outreg2 using vote_spillover, append excel

* Create the bar graph
graph bar votespillover, over(worried_climate, gap(300)) ///
    title("Estimated Vote Spillover by Climate Concern") ///
    ytitle("Estimated Spillover") ///
	b1title("Self Stated Climate Concern") ///
    blabel(bar, size(small) position(center))

graph export "vote_spillover_climateconcern.png", replace

* Create the dummy variables based on the value of 'votingplan'
gen voteEarly = (votingplan == "Early")
gen voteOED = (votingplan == "On the Election Day")
gen voteUndec = (votingplan == "Still need to decide")

* Making variable for climate exposure responses
gen climate_exposure_num = .
replace climate_exposure_num = 1 if climate_exposure == "Strongly disagree"
replace climate_exposure_num = 2 if climate_exposure == "Somewhat disagree"
replace climate_exposure_num = 3 if climate_exposure == "Neither agree nor disagree"
replace climate_exposure_num = 4 if climate_exposure == "Somewhat agree"
replace climate_exposure_num = 5 if climate_exposure == "Strongly agree"

* Create the bar graph
graph bar voteEarly voteOED voteUndec, over(climate_exposure_num, gap(300)) ///
    legend(label(1 "Voting Early") label(2 "Voting on Election Day") label(3 "Undecided")) ///
    stack ///
    title("Distribution of Voting Plans by Climate Change Exposure") ///
    ytitle("Percentage") ///
	b1title("Self Stated Climate Exposure") ///
    blabel(bar, size(small) position(center))
	
graph export "voteplans_climateexposure.png", replace

* Regressions for vote plans
regress voteEarly climate_exposure_num age, robust
regress voteOED climate_exposure_num age, robust
regress voteUndec climate_exposure_num age, robust