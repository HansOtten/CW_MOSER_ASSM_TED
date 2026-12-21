program RAEtoTXT;

{ convert a RAE dump from memory to a text file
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
  infile  : file of byte  ;
  outfile : text ;
  answer  : string ;
  dbyte : byte ;

begin
  writeln('V1.0 Convert a  ASSM/TED Moser RAE memory dump to text file') ;
  writeln('V1.0 Hans Otten, 2024');
    if paramstr(1) = ''
    then
      begin
        writeln('RAEtoTXT <sourcefile memorydump> <output text file  [Y]') ;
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
  while not eof(infile) do
    begin
      { skip line number }
      read(infile, dbyte) ;
      if eof(infile)
        then
          begin
            close(infile) ;
            close(outfile) ;
            exit
          end ;
      read(infile, dbyte) ;
      repeat
        read(infile, dbyte) ;
        write(outfile, chr(dbyte and $7F)) ;
      until (dbyte > $7F) or eof(infile) ;
      writeln(outfile);
    end ;
  close(infile) ;
  close(outfile) ;
end.

