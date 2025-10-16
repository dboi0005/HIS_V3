program SIMPLELOADER;

uses
  Vcl.Forms,
  fsimpleloader in 'fsimpleloader.pas' {f_simpleloader};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(Tf_simpleloader, f_simpleloader);
  Application.Run;
end.
