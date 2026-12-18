/* simulated YRBS-like rows: 20 strata x 2 PSUs x 2 students */
data yrbs;
  call streaminit(2017);
  do stratum = 1 to 20;
    do psu = 1 to 2;
      psu_eff = rand('normal', 0, 0.9);
      do k = 1 to 2;
        weight = 100 + 20*rand('uniform');
        qn8  = 1 + (rand('uniform') < 0.5);
        qn9  = 1 + (rand('uniform') < 0.5);
        p = 1/(1+exp(-(-0.3 + 0.8*(qn8=1) + psu_eff)));
        q26 = 1 + (rand('uniform') < p);
        output;
      end;
    end;
  end;
  drop psu_eff p k;
run;

/* as written: STRATA and WEIGHT only */
proc surveylogistic data=yrbs;
  model q26 = qn8 qn9;
  strata stratum;
  weight weight;
run;

/* with CLUSTER PSU, as the SURVEYFREQ steps in the same file do */
proc surveylogistic data=yrbs;
  model q26 = qn8 qn9;
  strata stratum;
  cluster psu;
  weight weight;
run;
