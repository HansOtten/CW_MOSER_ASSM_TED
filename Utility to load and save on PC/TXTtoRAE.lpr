program RAEtoTXT;

{ convert a text file to RAE dump file
  Hans Otten, 2024
}

{$mode objfpc}{$H+}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  Classes, sysutils;
  { you can add units after this }

var
  outfile  : file of byte  ;
  infile : text ;
  line,
  answer  : string ;
  cnt,
  linecnt : integer ;

begin
  writeln('V1.0 Convert a  text file to ASSM/TED Moser RAE memory dump ') ;
  writeln('V1.0 Hans Otten, 2024');
    if paramstr(1) = ''
    then
      begin
        writeln('TXTtoRAE <textfile > <output memorydump file  [Y]') ;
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
  linecnt := 16 ;
  while not eof(infile) do
    begin
      readln(infile, line) ;
      if length(line) > 0
        then
          begin
            { write line number }
            write(outfile, linecnt div $FF) ;
            write(outfile, linecnt mod $FF) ;
            linecnt := linecnt + 16 ;
            for cnt := 1 to (length(line) -1 ) do
              write(outfile,ord(line[cnt])) ;

            write(outfile, ord(line[cnt]) + $80)
          end ;
    end ;
  close(infile) ;
  close(outfile) ;
end.


