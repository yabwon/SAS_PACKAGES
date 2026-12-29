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

/*+SPFinit_intrnl_grabLastVersion+*/
%macro SPFinit_intrnl_grabLastVersion(
 packageName
,github=SASPAC /* github organization to check against */
,checkSPF=WORK /* location for temporary storage */
)/secure minoperator
des='SAS Packages Framework internal macro. Executable only inside selected SPF macros. Macro installs a package to a lacal directory for later inspection of metadata. Version 20261229.';
/* The macro should be called only inside a DoSubL() function in a data step. */
%local allowedSPFmacrosList;
%let allowedSPFmacrosList=CHECKFORUPDATEPACKAGES;
/*%if %sysmexecname(%sysmexecdepth-1) in (&allowedSPFmacrosList.) %then*/

%if %sysfunc(SYMEXIST(SPFinit_intrnl_GLV_triger)) %then
  %do;
    %if &SPFinit_intrnl_GLV_triger. in (&allowedSPFmacrosList.) %then
      %do;
      /*=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=*/
        /* package name to lowcases */
        %let packageName=%sysfunc(lowcase(%superq(packageName)));

        filename _ URL "https://raw.githubusercontent.com/&github./&packageName./main/&packageName..zip";
        %if %sysfunc(fexist(_)) %then
          %do;
            %put Extracting &packageName. package metadata.;
            filename _ DUMMY;
            proc printto log=_;
            run;
            filename packages "%sysfunc(pathname(&checkSPF.,L))";
            %installPackage(&packageName.,github=&github.) 
          %end;
        %else
          %do;
            %put Cannot find &packageName. package in &github. packages archive;
          %end;
        filename _ clear;
      /*=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=+=*/
      %end;
    %else
      %do;
        %put INFO: SAS Packages Framework internal macro.;
        %put INFO: Executable only inside &allowedSPFmacrosList. macros.;
      %end;
  %end;
%else
  %do;
    %put INFO: SAS Packages Framework internal macro.;
    %put INFO: Executable only inside &allowedSPFmacrosList. macros!;
  %end;
%mend SPFinit_intrnl_grabLastVersion;


