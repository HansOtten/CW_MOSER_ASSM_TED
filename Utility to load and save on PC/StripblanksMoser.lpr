program StripblanksMoser;

{ V 1.0 Hans Otten, february 2024 }


{$mode objfpc}{$H+}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  Classes, sysutils;
  { you can add units after this }

var
  infile,
  outfile : text ;
  line,
  outline,
  answer  : string ;
  linecnt,
  cnt     : integer ;

begin
  writeln('V1.0 Strip blanks from captured ASSM/TED Moser source file') ;
  writeln('V1.0 Hans Otten, 2024');
  if paramstr(1) = ''
    then
      begin
        writeln('Syntax: StripBlanksMoser <sourcefile with blanks> <output source file to upload to ASSM/TED> [Y]') ;
        writeln('Y to overwrite outputfile without question asked') ;
        exit
      end;
  assign(infile,paramstr(1)) ;
  if FileExists(paramstr(1))
    then
      reset(infile)
    else
      begin
        writeln('No such file') ;
        exit
      end;
  if paramstr(2) = ''
    then
      begin
        writeln('No output file given') ;
        exit
      end;
  assign (outfile, paramstr(2)) ;
  if FileExists(paramstr(2))
    then
      begin
        if not ((paramstr(3) = 'y') or (paramstr(3) = 'Y'))
          then
            begin
              write('Overwrite ', paramstr(2), '[Y/n]') ;
              readln(answer) ;
              if (answer = 'n') or (answer = 'N')
                then
                  exit
             end;
      end ;
  rewrite(outfile) ;
  linecnt := 0 ;
  cnt := 1 ;
  while not eof(infile) do
    begin
      readln(infile, line) ;
      outline := line ;
      { strip leading blank }
      if length(outline) > 2
         then
           if outline[1] = ' '
             then
               begin
                 for cnt := 2 to length(line) do
                   outline[cnt-1] :=  outline[cnt] ;
                 outline[length(line)] := ' ' ;
               end;
      { strip blank after after linenumber }
      if length(outline) > 7
         then
           if outline[5] = ' '
             then
               begin
                 for cnt := 7 to length(outline) do
                   outline[cnt-2] :=  outline[cnt] ;
                 outline[length(outline)] := ' ' ;
                 outline[length(outline) - 1 ] := ' ' ;
               end;
      writeln(outfile, outline) ;
      linecnt := linecnt + 1
    end;
  writeln(outfile) ;
  close(infile) ;
  close(outfile) ;
  writeln('StripBlanksMoser ', linecnt, ' lines with blanks stripped to ',paramstr(2)) ;
end.

