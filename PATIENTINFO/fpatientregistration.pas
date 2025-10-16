unit fpatientregistration;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, dxSkinsCore, dxSkinBasic,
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
  dxSkinXmas2008Blue, dxCore, cxClasses, cxLookAndFeels, dxSkinsForm,
  cxGraphics, cxControls, cxLookAndFeelPainters, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, Vcl.Menus,
  cxContainer, cxTextEdit, cxMaskEdit, cxButtonEdit, Vcl.StdCtrls, cxButtons,
  Vcl.Buttons, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  Tf_patientregistration = class(TForm)
    Panel1: TPanel;
    dxSkinController1: TdxSkinController;
    Panel2: TPanel;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxButtonEdit1: TcxButtonEdit;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    SpeedButton5: TSpeedButton;
    SpeedButton6: TSpeedButton;
    SpeedButton7: TSpeedButton;
    SpeedButton8: TSpeedButton;
    SpeedButton9: TSpeedButton;
    SpeedButton10: TSpeedButton;
    brw_patientinfo: TFDQuery;
    ds_patientinfo: TDataSource;
    brw_patientinfoLASTNAME: TStringField;
    brw_patientinfoFIRSTNAME: TStringField;
    brw_patientinfoMIDDLENAME: TStringField;
    brw_patientinfoSUFFIX: TStringField;
    brw_patientinfoDOB: TSQLTimeStampField;
    brw_patientinfoSEX: TStringField;
    cxGrid1DBTableView1LASTNAME: TcxGridDBColumn;
    cxGrid1DBTableView1FIRSTNAME: TcxGridDBColumn;
    cxGrid1DBTableView1MIDDLENAME: TcxGridDBColumn;
    cxGrid1DBTableView1SUFFIX: TcxGridDBColumn;
    cxGrid1DBTableView1DOB: TcxGridDBColumn;
    cxGrid1DBTableView1SEX: TcxGridDBColumn;
    SpeedButton11: TSpeedButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure SpeedButton7Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure cxButtonEdit1PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure cxButtonEdit1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
    patID: Integer;
    procedure searchPatient;
  end;

var
  f_patientregistration: Tf_patientregistration;

implementation

{$R *.dfm}

uses dm1, fnewPatientSearch;

procedure Tf_patientregistration.cxButtonEdit1KeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key = #$D then
    searchPatient;
end;

procedure Tf_patientregistration.cxButtonEdit1PropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
begin
  searchPatient;
end;

procedure Tf_patientregistration.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure Tf_patientregistration.searchPatient;
begin
  brw_patientinfo.Close;
  brw_patientinfo.SQL[2] := 'WHERE "CANCELLED" = ''N'' AND "ID" <> 0 AND ("LASTNAME" LIKE :filter OR "FIRSTNAME" like :filter OR "ID" = :id)';
  brw_patientinfo.ParamByName('filter').Value := '%' + cxButtonEdit1.Text + '%';
  brw_patientinfo.ParamByName('id').AsInteger := patID;
  brw_patientinfo.Open();
end;

procedure Tf_patientregistration.SpeedButton4Click(Sender: TObject);
begin
  f_newPatientSearch := Tf_newPatientSearch.Create(nil);
  f_newPatientSearch.ShowModal;
end;

procedure Tf_patientregistration.SpeedButton7Click(Sender: TObject);
begin
  Close;
end;

end.
