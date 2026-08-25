clear

use lfs_dataset_2024.dta

findname, type (int) local(numvars)
codebook `numvars'

* generate new variables
generate hrlyearn_adj = hrlyearn / 100
generate unpaidot_adj = unpaidot / 10
generate uhrsmain_adj = uhrsmain / 10

recode yaway (0/4 = 1 "absent part-week") (5 = 2 "not absent") (else = .), generate(yaway_simple)
recode xtrahrs (0 = 1 "no overtime") (else = 2 "overtime"), generate(overtime_binary)

* label new variables
label variable hrlyearn_adj "Usual hourly wages (adjusted)"
label variable overtime_binary "Whether overtime worked"
label variable uhrsmain_adj "Usual hours worked per week at main job (adjusted)"
label variable unpaidot_adj "Unpaid overtime hours in reference week (adjusted)"
label variable yaway_simple "Whether part-week absent"

* regression analysis
reg hrlyearn_adj ib3.age_12 ib2.cowmain ib2.educ ib4.firmsize ib2.yaway_simple ib3.immig##ib35.prov ib1.marstat ib1.noc_10 ib1.schooln ib1.sex tenure ib1.union unpaidot_adj ib1.overtime_binary c.uhrsmain_adj##c.uhrsmain_adj
