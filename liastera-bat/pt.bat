@echo off
:: Legacy launcher from before the Perl rewrite (see ../liastera-txt/).
:: It expects a script called GetFileNames_T.pl in the same folder, which
:: no longer exists under that name/layout - kept here for reference only.
:: To build a TXT playlist today, just run "perl liastera-txt.pl" from
:: your video folder instead.
set /p variable=" FileName of TXT File? "
perl GetFileNames_T.pl > %variable%.txt
mpv -ontop -playlist  %variable%.txt
