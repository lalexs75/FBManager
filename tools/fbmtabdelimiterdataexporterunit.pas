{ Free DB Manager

  Copyright (C) 2005-2025 Lagunov Aleksey  alexs75 at yandex.ru

  This source is free software; you can redistribute it and/or modify it under
  the terms of the GNU General Public License as published by the Free
  Software Foundation; either version 2 of the License, or (at your option)
  any later version.

  This code is distributed in the hope that it will be useful, but WITHOUT ANY
  WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS
  FOR A PARTICULAR PURPOSE.  See the GNU General Public License for more
  details.

  A copy of the GNU General Public License is available on the World Wide Web
  at <http://www.gnu.org/copyleft/gpl.html>. You can also obtain it by writing
  to the Free Software Foundation, Inc., 59 Temple Place - Suite 330, Boston,
  MA 02111-1307, USA.
}

unit fbmTabDelimiterDataExporterUnit;

{$I fbmanager_define.inc}

interface

uses
  Classes, SysUtils, fpDBExport;

type

  { TCustomTabExporter }

  TCustomTabExporter = Class(TCustomFileExporter)
  private
    //FCSVOut: TCSVBuilder;
//    function GetCSVFormatsettings: TCSVFormatSettings;
//    procedure SetCSVFormatSettings(const AValue: TCSVFormatSettings);
    FCurLine: String;
  protected
//    Function CreateFormatSettings : TCustomExportFormatSettings; override;
    procedure DoBeforeExecute; override;
    procedure DoAfterExecute; override;
    procedure DoDataHeader; override;
    procedure ExportField(EF : TExportFieldItem); override;
    procedure DoDataRowEnd; override;
  public
    Constructor Create(Aowner : TComponent); override;
//    Property FormatSettings : TCSVFormatSettings Read GetCSVFormatsettings Write SetCSVFormatSettings;
  end;

  { TCSVExporter }


  TTabExporter = Class(TCustomTabExporter)
  Published
    Property FileName;
    Property Dataset;
    Property ExportFields;
    Property FromCurrent;
    Property RestorePosition;
    Property FormatSettings;
    Property OnExportRow;
  end;

Procedure RegisterCSVExportFormat;
Procedure UnRegisterCSVExportFormat;

Const
  TabSCSVExport      = 'TabCSV';
  TabSCSVExtensions  = '.csv;.txt';

ResourceString
  TabSCSVDescription = 'Tab-Separated Values (CSV)';



implementation
//uses fpDBExport;

procedure RegisterCSVExportFormat;
begin
  ExportFormats.RegisterExportFormat(TabSCSVExport, TabSCSVDescription, TabSCSVExtensions,TTabExporter);
end;

procedure UnRegisterCSVExportFormat;
begin
  ExportFormats.UnRegisterExportFormat(TabSCSVExport);
end;

{ TCustomTabExporter }
{
function TCustomTabExporter.CreateFormatSettings: TCustomExportFormatSettings;
begin
  Result:=inherited CreateFormatSettings;
end;
}
procedure TCustomTabExporter.DoBeforeExecute;
begin
  inherited DoBeforeExecute;
  OpenTextFile;
end;

procedure TCustomTabExporter.DoAfterExecute;
begin
  inherited DoAfterExecute;
  CloseTextFile;
end;

procedure TCustomTabExporter.DoDataHeader;
begin
  inherited DoDataHeader;
  FCurLine:='';
end;

procedure TCustomTabExporter.ExportField(EF: TExportFieldItem);
begin
  inherited ExportField(EF);
  if FCurLine <> '' then FCurLine:=FCurLine + #9;
//  FCurLine:=FCurLine + EF.Field.DisplayText;
  FCurLine:=FCurLine + FormatField(EF.Field);
end;

procedure TCustomTabExporter.DoDataRowEnd;
begin
  inherited DoDataRowEnd;
  WriteLn(TextFile, FCurLine);
  FCurLine:='';
end;

constructor TCustomTabExporter.Create(Aowner: TComponent);
begin
  inherited Create(Aowner);
end;

initialization
  RegisterCSVExportFormat;
end.

