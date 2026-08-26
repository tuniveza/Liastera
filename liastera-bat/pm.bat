@echo off
:: Legacy launcher from before the Perl rewrite (see ../liastera-m3u8/).
:: It expects a script called GetFileNames_M.pl in the same folder, which
:: no longer exists under that name/layout - kept here for reference only.
:: To build an M3U8 playlist today, just run "perl liastera-m3u8.pl" from
:: your video folder instead.
set /p variable=" FileName of M3U File? "
perl GetFileNames_M.pl > %variable%.m3u8
mpv -ontop -playlist  %variable%.m3u8
