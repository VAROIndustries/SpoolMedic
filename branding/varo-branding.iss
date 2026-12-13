[Setup]
; [Setup] must stay on line 1: it closes any [Code] section of the including script before these ; comments.
; VARO Industries installer branding. Shared across VARO installers; keep copies in sync.
; Usage: #include "branding\varo-branding.iss" at the end of the app's .iss.
; 2x-size bitmaps: Inno scales them down, so they stay sharp on high-DPI screens.
WizardImageFile=branding\varo-wizard.bmp
WizardSmallImageFile=branding\varo-small.bmp
; Show the welcome page so the logo and apps link appear before install too.
DisableWelcomePage=no

[Code]
procedure VaroOpenApps(Sender: TObject);
var ErrorCode: Integer;
begin
  ShellExec('open', 'https://varo.industries/apps', '', '', SW_SHOWNORMAL, ewNoWait, ErrorCode);
end;

procedure VaroAddLink(Page: TNewNotebookPage; Left: Integer);
var Link: TNewStaticText;
begin
  Link := TNewStaticText.Create(WizardForm);
  Link.Parent := Page;
  Link.Caption := 'More apps from VARO Industries: varo.industries/apps';
  Link.Cursor := crHand;
  Link.Font.Color := clHotLight;
  Link.Font.Style := [fsUnderline];
  Link.OnClick := @VaroOpenApps;
  Link.Left := Left;
  Link.Top := Page.Height - ScaleY(28);
end;

// Event attribute, so it coexists with an app's own InitializeWizard.
<event('InitializeWizard')>
procedure VaroInitializeWizard();
begin
  VaroAddLink(WizardForm.WelcomePage, WizardForm.WelcomeLabel2.Left);
  VaroAddLink(WizardForm.FinishedPage, WizardForm.FinishedLabel.Left);
end;
