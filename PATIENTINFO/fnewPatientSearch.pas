unit fnewPatientSearch;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBasic,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, Vcl.ComCtrls, dxCore, cxDateUtils, Vcl.Buttons,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxLabel, cxTextEdit, Vcl.ExtCtrls,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  Tf_newPatientSearch = class(TForm)
    Panel1: TPanel;
    cxTextEdit1: TcxTextEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxTextEdit2: TcxTextEdit;
    cxLabel3: TcxLabel;
    cxDateEdit1: TcxDateEdit;
    SpeedButton4: TSpeedButton;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1LASTNAME: TcxGridDBColumn;
    cxGrid1DBTableView1FIRSTNAME: TcxGridDBColumn;
    cxGrid1DBTableView1MIDDLENAME: TcxGridDBColumn;
    cxGrid1DBTableView1SUFFIX: TcxGridDBColumn;
    cxGrid1DBTableView1DOB: TcxGridDBColumn;
    cxGrid1DBTableView1SEX: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    brw_NewPatient: TFDQuery;
    ds_NewPatient: TDataSource;
    brw_NewPatientID: TSingleField;
    brw_NewPatientLASTNAME: TStringField;
    brw_NewPatientFIRSTNAME: TStringField;
    brw_NewPatientMIDDLENAME: TStringField;
    brw_NewPatientSUFFIX: TStringField;
    brw_NewPatientDOB: TSQLTimeStampField;
    cxGrid1DBTableView1ID: TcxGridDBColumn;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton7: TSpeedButton;
    procedure SpeedButton7Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure SpeedButton4Click(Sender: TObject);
    procedure cxTextEdit1KeyPress(Sender: TObject; var Key: Char);
    procedure cxTextEdit2KeyPress(Sender: TObject; var Key: Char);
    procedure cxDateEdit1KeyPress(Sender: TObject; var Key: Char);
    procedure cxDateEdit1PropertiesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure checkReqFields;
  end;

var
  f_newPatientSearch: Tf_newPatientSearch;

implementation

{$R *.dfm}

uses dm1;

procedure Tf_newPatientSearch.checkReqFields;
begin
  if cxTextEdit1.Text <> '' then
    cxTextEdit1.Style.BorderColor := cl3DLight
  else
    cxTextEdit1.Style.BorderColor := clRed;

  if cxTextEdit2.Text <> '' then
    cxTextEdit2.Style.BorderColor := cl3DLight
  else
    cxTextEdit2.Style.BorderColor := clRed;

  if cxDateEdit1.Text <> '' then
    cxDateEdit1.Style.BorderColor := cl3DLight
  else
    cxDateEdit1.Style.BorderColor := clRed;


end;

procedure Tf_newPatientSearch.cxDateEdit1KeyPress(Sender: TObject;
  var Key: Char);
begin
  checkReqFields;
end;

procedure Tf_newPatientSearch.cxDateEdit1PropertiesChange(Sender: TObject);
begin
  checkReqFields
end;

procedure Tf_newPatientSearch.cxTextEdit1KeyPress(Sender: TObject;
  var Key: Char);
begin
  checkReqFields;
end;

procedure Tf_newPatientSearch.cxTextEdit2KeyPress(Sender: TObject;
  var Key: Char);
begin
  checkReqFields;
end;

procedure Tf_newPatientSearch.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure Tf_newPatientSearch.SpeedButton4Click(Sender: TObject);
begin
  with dm_1 do
  begin
    if (cxTextEdit1.Text = '') OR (cxTextEdit2.Text = '') OR (cxDateEdit1.Text = '') then
      MessageDlg('Please fill all the required fields', mtInformation, [mbOK], 0)
    else
    begin
      brw_NewPatient.Close;
      brw_NewPatient.SQL[2] := 'WHERE "LASTNAME" = :lastname AND "FIRSTNAME" = :firstname AND "DOB" = :dob AND "CANCELLED" = ''N''';
      brw_NewPatient.ParamByName('lastname').Value := cxTextEdit1.Text;
      brw_NewPatient.ParamByName('firstname').Value := cxTextEdit2.Text;
      brw_NewPatient.ParamByName('dob').Value := cxDateEdit1.Text;
      brw_NewPatient.Open();

      if brw_NewPatient.RecordCount > 0 then
      begin
        SpeedButton1.Enabled := False;
        SpeedButton2.Enabled := True;
      end
      else
      begin
        SpeedButton1.Enabled := True;
        SpeedButton2.Enabled := False;
      end;
    end;
  end;
end;

procedure Tf_newPatientSearch.SpeedButton7Click(Sender: TObject);
begin
  Close;
end;

end.
