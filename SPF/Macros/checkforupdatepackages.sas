/*+headerPackage+*/
/**############################################################################**/
/*                                                                              */
/*  Copyright Bartosz Jablonski, since July 2019 onward.                        */
/*                                                                              */
/*  Code is free and open source. If you want - you can use it.                 */
/*  I tested it the best I could                                                */
/*  but it comes with absolutely no warranty whatsoever.                        */
/*  If you cause any damage or something - it will be your own fault.           */
/*  You have been warned! You are using it on your own risk.                    */
/*  However, if you decide to use it do not forget to mention author:           */
/*  Bartosz Jablonski (yabwon@gmail.com)                                        */
/*                                                                              */
/*  Here is the official version:                                               */
/*
  Copyright (c) 2019 - 2027 Bartosz Jablonski (yabwon@gmail.com)

  Permission is hereby granted, free of charge, to any person obtaining a copy
  of this software and associated documentation files (the "Software"), to deal
  in the Software without restriction, including without limitation the rights
  to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
  copies of the Software, and to permit persons to whom the Software is
  furnished to do so, subject to the following conditions:

  The above copyright notice and this permission notice shall be included 
  in all copies or substantial portions of the Software.

  THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
  IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
  FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
  AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
  LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
  OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
  SOFTWARE.
                                                                                */
/**############################################################################**/

/*** HELP START ***/
/* SPF (SAS Packages Framework) is a set of macros: 
   - to install, 
   - to load, 
   - to get help, 
   - to unload, or 
   - to generate SAS packages.

  SAS Packages Framework, version 20261229.
  See examples below.

  A SAS package is a zip file containing a group of files
  with SAS code (macros, functions, data steps generating 
  data, etc.) wrapped up together and %INCLUDEed by
  a single load.sas file (also embedded inside the zip).

Contributors: 
- Stu Sztukowski 
    LinkedIn: https://www.linkedin.com/in/statsguy/ 
    GitHub: https://github.com/stu-code
- Ken Nakamatsu 
    LinkedIn: https://www.linkedin.com/in/k-nkmt 
    GitHub: https://github.com/k-nkmt

*/
/*** HELP END ***/

/*+checkForUpdatePackages+*/
%macro checkForUpdatePackages(
 archive
,lib=WORK
,autoUpdate=0
)/minoperator
des = 'Macro to request comparison of SAS package versions, local vs. on-line, version 20261229. Run %checkForUpdatePackages(HELP) for help info.'
;
%if (%qupcase(&archive.) = HELP) %then
  %do;
    %local options_tmp ;
    %let options_tmp = ls=%sysfunc(getoption(ls)) ps=%sysfunc(getoption(ps))
     %sysfunc(getoption(notes)) %sysfunc(getoption(source)) %sysfunc(getoption(source2))
     msglevel=%sysfunc(getoption(msglevel))
    ;
    options NOnotes NOsource NOsource2 ls=MAX ps=MAX msglevel=N;
    %put ;
    %put ##############################################################################################;
    %put ###       This is short help information for the `checkForUpdatePackages` macro              #;
    %put #--------------------------------------------------------------------------------------------#;;
    %put #                                                                                            #;
    %put # Macro to request comparison of SAS package versions, local vs. on-line, version `20261229` #;
    %put #                                                                                            #;
    %put # A SAS package is a zip file containing a group                                             #;
    %put # of SAS codes (macros, functions, data steps generating                                     #;
    %put # data, etc.) wrapped up together and embedded inside the zip.                               #;
    %put #                                                                                            #;
    %put # The `%nrstr(%%checkForUpdatePackages())` macro compares version of locally installed                #;
    %put # packages against version available in a pointed packages archive. An automated update      #;
    %put # can be triggered too.                                                                      #;
    %put #                                                                                            #;
    %put # In case the packages fileref is a multi-directory one and a package is installed in        #;
    %put # multiple directories only the version from the first will be selected for check.           #;
    %put #                                                                                            #;
    %put #--------------------------------------------------------------------------------------------#;
    %put #                                                                                            #;
    %put #### Parameters:                                                                             #;
    %put #  - `archive=`    *Optional.* A name of an archive (a user or an organization in GitHub)    #;
    %put #                  that is checked for newer versions of installed packages.                 #;
    %put #                  Allows an easy set of the search path for packages available on GitHub:   #;
    %put #                   `https://raw.githubusercontent.com/<archive>/<githubRepo>/.../`          #;
    %put #                  All characters except `[A-z0-9_.-]` are compressed.                       #;
    %put #                  When empty, by default the SASPAC archive is used.                        #;
    %put #                                                                                            #;
    %put #  - `lib=`        *Optional.* A name of a library used as a basis for metadata extraction.  #;
    %put #                  Inside that library a sub-directory named `SPF_pckgs_<archive>_YYYYMMDD`  #;
    %put #                  is created. By default WORK is used.                                      #;
    %put #                                                                                            #;
    %put # - `autoUpdate=`  *Optional.* Indicates if packages with versions lower then the latest     #;
    %put #                  should be automatically updated.                                          #;
    %put #                  Default value of zero (`0`) means "No", one (`1`) means "Yes".            #;
    %put #                                                                                            #;
    %put #                  **REMEMBER!** When the `autoUpdate` is used the installation will be      #;
    %put #                  executed according to the directories order! If your `packages` fileref   #;
    %put #                  points to directories A and B (in that order), and the obsolete package   #;
    %put #                  is located in B, newer version _still_ will be installed in A.            #;
    %put #                  (%str(It%'s not a bug, it%'s a feature))                                          #;
    %put #                                                                                            #;
    %put #--------------------------------------------------------------------------------------------#;
    %put #                                                                                            #;
    %put # Visit: `https://github.com/yabwon/SAS_PACKAGES/tree/main/SPF/Documentation`                #;
    %put # to learn more.                                                                             #;
    %put # Tutorials available at: `https://github.com/yabwon/HoW-SASPackages`                        #;
    %put #                                                                                            #;
    %put #### Example #################################################################################;
    %put #                                                                                            #;
    %put #   Enabling the SAS Package Framework                                                       #;
    %put #   from the local directory and checking need for update.                                   #;
    %put #                                                                                            #;
    %put #   Assume that the `SPFinit.sas` file                                                       #;
    %put #   is located in the "C:/SAS_PACKAGES/" folder.                                             #;
    %put #                                                                                            #;
    %put #   Run the following code in your SAS session to check packages status:                     #;
    %put ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~sas;
    %put  %nrstr( filename packages "C:/SAS_PACKAGES"; %%* setup a directory for packages;             );
    %put  %nrstr( %%include packages(SPFinit.sas);      %%* enable the framework;                      );
    %put  ;
    %put  %nrstr( %%checkForUpdatePackages()            %%* check the package versions;                );
    %put ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~;
    %put ##############################################################################################;
    %put ;
    options &options_tmp.;
    %GOTO ENDofcheckForUpdatePackages;
  %end;

/* Parameters check */
%if %sysevalf(%superq(archive)=,boolean) %then %let archive=SASPAC;
%let autoUpdate=%EVAL(%qupcase(%superq(autoUpdate)) in (1 Y YES T TRUE));

%local options_tmp;
%let options_tmp = ls=%sysfunc(getoption(ls)) ps=%sysfunc(getoption(ps))
 %sysfunc(getoption(notes)) %sysfunc(getoption(source)) %sysfunc(getoption(source2))
 msglevel=%sysfunc(getoption(msglevel)) %sysfunc(getoption(dlcreatedir))
;
options NOsource NOsource2 ls=MAX ps=MAX msglevel=N dlcreatedir;
options notes;
%if &autoUpdate. %then %put NOTE: AUTOMATIC PACKAGES UPDATE WILL BE EXECUTED.;
options NOnotes;
%local timestamp checkSPF SPFinit_intrnl_GLV_triger;
/*%let timestamp=%sysfunc(datetime(),b8601dt.);*/
%let timestamp=%sysfunc(date(),yymmddn8.);

%let checkSPF=_1;
%do %while(%sysfunc(pathname(&checkSPF.,L)) NE );
  %let checkSPF=_%sysfunc(RAND(integer,1,999999));
  /*%put &=checkSPF.;*/
%end;
libname &checkSPF. "%sysfunc(pathname(&lib.))/SPF_pckgs_&archive._&timestamp.";
/* get the summary of current setup */
%listPackages(&checkSPF..CURENT,quiet=1)

/* Shell data sets */
data &checkSPF..from_archive;
  stop;
  set &checkSPF..CURENT;
run;
data &checkSPF..LT;
  length package $ 64 version $ 32;  
  stop;
run;

/*
Check if repo has latesttag.json file

If the latesttag.json file does not exist in the ".github/main" then each package listed
is copied localy to extract metadata about a package.

The structure of the latesttag.json should be as follows:

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~json

[
  {
    "package": "packageA",
    "version": "1.2.3"
  },
  {
    "package": "packageB",
    "version": "2.3.4"
  },
  
  ...
  
  {
    "package": "packageZ",
    "version": "8.9.0"
  }
]

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

*/
filename _____LT1 URL "https://raw.githubusercontent.com/&archive./.github/main/latesttag.json" lrecl=1 recfm=n;
%if %sysfunc(fexist(_____LT1)) %then
  %do;
    filename _____LT2 TEMP lrecl=1 recfm=n;
    data _null_;
      rc=fcopy("_____LT1","_____LT2");
      if rc then put "WARNING: the latesttag.json file cannot be accessed...";
      call symputX('latesttagFAILED', rc, "L");
    run;
    %if NOT &latesttagFAILED. %then
      %do;
        libname _______j JSON FILEREF=_____LT2;
        data &checkSPF..LT;
          length package $ 64 version $ 32;  
          set _______j.root;
          keep package version;
          /*put _ALL_;*/
        run;
        libname _______j clear;
      %end;
    filename _____LT2 clear;
  %end;
filename _____LT1 clear;

/*
A local temporary copy of a package zip file is downloaded to extract metadata
*/
proc sort data=&checkSPF..CURENT(where=(TAG="VERSION"));
  by PackageZIP baseNumber tagNumber;
run;
data _null_;
  set &checkSPF..CURENT end=_E_;
  by PackageZIP;

  if 1=_N_ then
    do;
      length package $ 64;
      declare hash LT(dataset:"&checkSPF..LT");
      LT.defineKey("package");
      LT.defineDone();
    end;

  if first.PackageZIP then
    do;
      package=scan(PackageZIP,1,".");
      if LT.check() then
        rc+^doSubL(cats('options nonotes ps=min;'
                       ,'%let SPFinit_intrnl_GLV_triger=CHECKFORUPDATEPACKAGES;'
                       ,'%SPFinit_intrnl_grabLastVersion('
                       ,package
                       ,",github=&archive.,checkSPF=&checkSPF.)"
                       ));
      else put "Using " package "package metadata.";
    end;

  if _E_ and rc;
    rc = doSubL('
      options nonotes ps=min;
      filename _ DUMMY;
      proc printto log=_;
      run;
      filename packages "%sysfunc(pathname(&checkSPF.,L))";
      %listPackages(&checkSPF..FROM_ARCHIVE,quiet=1)
      ');
  stop;
run;
%symdel SPFinit_intrnl_GLV_triger / nowarn;

/* Comparison of installed and the latest available version */
proc sql noprint;
  create table &checkSPF..SUMMARY(compress=YES) as
  select 
    a.base label="Package file location" as base
  , scan(a.PackageZIP,1,".") label="Package name" as package
  , a.value label="The Installed Version" length 32 as theInstalledVersion
  , b.value label="The Latest Version" length 32 as theLatestVersion
  , case when (
    (
      (input(scan(a.value,1,".","M"),best.)+0)*1e8
    + (input(scan(a.value,2,".","M"),best.)+0)*1e4
    + (input(scan(a.value,3,".","M"),best.)+0)*1e0
    )
    <
    (
      (input(scan(b.value,1,".","M"),best.)+0)*1e8
    + (input(scan(b.value,2,".","M"),best.)+0)*1e4
    + (input(scan(b.value,3,".","M"),best.)+0)*1e0
    ) 
    and 
      a.baseNumber=min(a.baseNumber) /* only for the first directory */
  ) then "Yes" else " " end label="Suggested for update" as suggestedForUpdate
  from
  &checkSPF..CURENT as a
  left join
  (
  select catx(".",package,"zip") as PackageZIP, version as value from &checkSPF..LT
  union
  select PackageZIP, value from &checkSPF..FROM_ARCHIVE(where=(TAG="VERSION"))
  ) as b
  on
  a.PackageZIP=b.PackageZIP
  group by a.PackageZIP
  ;
  /**/
  drop table &checkSPF..CURENT;
  drop table &checkSPF..FROM_ARCHIVE;
  drop table &checkSPF..LT;
  /**/
quit;

/* Summary printout */
title 'Summary of %CheckForUpdatePackages() macro for' " &archive. packages archive";
footnote "Data location: %sysfunc(pathname(&checkSPF.,L))";
proc Print data=&checkSPF..SUMMARY label;
var package base theInstalledVersion theLatestVersion suggestedForUpdate;
run;
title;
footnote;

/* Print in LOG the list of packages sugested for update */
data _null_;
  set &checkSPF..SUMMARY end=_E_;
  
  length str $ 32767; retain str;
  if 1=_N_ then str = '%installPackage(';

  if suggestedForUpdate="Yes" then
    do;
      str = catx(" ",str,package);
      somethingToUpdate+1;
    end;

  /* drop */
  length f $ 8;
  rc = filename(f,catx("/",pathname("&checkSPF.",'L'),cats(package,".zip")));
  rc = fdelete(f);
  rc = filename(f);

  if 1=_E_ and somethingToUpdate then 
    do;
      str = cats(str,",gitHub=&archive.)");
      put @2 " " / @2 str / @2 " " /;
      /* execute %installPackage() macro when autoUpdate is orderd - see reminder in the help notes */
      if &autoUpdate. then 
        call execute(cats('%nrstr(',str,')'));
    end;
run;

libname &checkSPF. clear;
options &options_tmp.;
%ENDofcheckForUpdatePackages:
%mend checkForUpdatePackages;

/*
libname _1 "R:\";
%checkForUpdatePackages(HELP)
%checkForUpdatePackages() 
*/

/*
%checkForUpdatePackages(autoUpdate=1)
*/

/*
%checkForUpdatePackages(archive=PharmaForest)
*/

/*
filename packages "R:\";

%installPackage( sasjscore(4.60.0) ,gitHub=SASPAC)
filename packages ("C:\SAS_WORK\SAS_PACKAGES" "R:\");
%installPackage( sasjscore(4.60.0) ,gitHub=SASPAC)

%checkForUpdatePackages()
%checkForUpdatePackages(archive=PharmaForest)

%SPFinit_intrnl_GLV()
%let SPFinit_intrnl_GLV_triger = 1;
%SPFinit_intrnl_GLV()
%symdel SPFinit_intrnl_GLV_triger / nowarn;
*/


/*
“Seek freedom and become captive of your desires. Seek discipline and find your liberty.” - Frank Herbert, Chapterhouse: Dune
*/
/* end of SPFinit.sas file */

