library PatientInfo;

{ Important note about DLL memory management: ShareMem must be the
  first unit in your library's USES clause AND your project's (select
  Project-View Source) USES clause if your DLL exports any procedures or
  functions that pass strings as parameters or function results. This
  applies to all strings passed to and from your DLL--even those that
  are nested in records and classes. ShareMem is the interface unit to
  the BORLNDMM.DLL shared memory manager, which must be deployed along
  with your DLL. To avoid using BORLNDMM.DLL, pass string information
  using PChar or ShortString parameters. }

uses
  System.SysUtils,
  dxCore,
  System.Classes,
  fpatientregistration in 'fpatientregistration.pas' {f_patientregistration},
  dm1 in 'dm1.pas' {dm_1: TDataModule},
  fnewPatientSearch in 'fnewPatientSearch.pas' {f_newPatientSearch};

{$R *.res}

procedure PatientRegistration(USERID: Integer); stdcall;
begin
  f_patientregistration := Tf_patientregistration.Create(nil);
  dm_1 := Tdm_1.Create(nil);

  with f_patientregistration do
  begin
    brw_patientinfo.Close;
    brw_patientinfo.SQL[2] := 'WHERE "CANCELLED" = ''N''';
    brw_patientinfo.Open();

    ShowModal;
  end;
end;

exports PatientRegistration;

begin
  dxUnitsLoader.Initialize;
end.
