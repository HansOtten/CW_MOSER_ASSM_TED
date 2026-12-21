program AddNumbersMoser;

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
  answer  : string ;
  linecnt,
  cnt     : integer ;

begin
    writeln('V1.0 Add numbers 0001-9999 to source file to make a ASSM/TED Moser source file') ;
  writeln('V1.0 Hans Otten, 2024');

  if paramstr(1) = ''
    then
      begin
        writeln('Add numbers 0001-9999 to ASSM/TED Moser source') ;
        writeln('AddnumbersMoser <sourcefile without numbers> <output source file with numbers> [Y]') ;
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
  cnt := 1 ; ;
  while not eof(infile) do
    begin
      readln(infile, line) ;
      if cnt < 10
        then write(outfile,'000', cnt:1)
      else if cnt < 100
        then write(outfile,'00', cnt:2)
      else if cnt < 1000
        then write(outfile,'0', cnt:3)
      else
        writeln(outfile,cnt:4) ;
      writeln(outfile, line) ;
      cnt := cnt + 1 ;
      linecnt := linecnt + 1 ;
    end;
  writeln(outfile) ;
  close(infile) ;
  close(outfile) ;
  writeln('V1.0 AddNumbersMoser ', linecnt,' lines with numbers added to ',paramstr(2)) ;
end.

