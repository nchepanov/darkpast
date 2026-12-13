program Project1;

{$mode delphi}{$H+}

uses
  Interfaces, Forms, SysUtils,
  Unit1 in 'Unit1.pas' {Form1},
  Unit2 in 'Unit2.pas' {Form2},
  Unit3 in 'Unit3.pas' {Form3};

begin
  // The original was written for a Russian locale: inputs use ',' as decimal separator.
  DefaultFormatSettings.DecimalSeparator := ',';
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TForm2, Form2);
  Application.CreateForm(TForm3, Form3);
  Application.Run;
end.
