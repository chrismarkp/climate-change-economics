use "D:\Middlebury\Classes\ECON Major\Climate Change Econ\EnvironmentalAttitudes.dta", clear

* Generate the grouped bar graph
graph hbar, over(carbon_tax) over(global_take_risk) asyvars ///
title("Carbon Tax Support by Risk-Taking Preference") ///
blabel(bar, size(vsmall) color(black) format(%9.1f)) ///
ytitle("Percent of Respondents") ///
legend(label(1 "Strongly oppose") label(2 "Somewhat oppose") label(3 "Neither oppose nor support") label(4 "Somewhat support") label(5 "Strongly support"))
