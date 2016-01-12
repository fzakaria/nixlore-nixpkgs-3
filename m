From: "retrry" <retrry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Blank screen instead of monitor in kde5 kscreen settings window
Date: Tue, 12 Jan 2016 12:11:07 +0000
Message-ID: <12331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12331
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't modify my kscreen configuration as I only see white space instead of my current monitors in kscreen settings.

I tried to run kscreen settings from command line:

```
$ kcmshell5 kcm_kscreen 
kf5.kservice.sycoca: ERROR: KSycoca database corruption!
kf5.kservice.sycoca: ERROR: KSycoca database corruption!
kf5.kservice.sycoca: ERROR: KSycoca database corruption!
kf5.kservice.sycoca: ERROR: KSycoca database corruption!
Recreating ksycoca file ("/home/user/.cache/ksycoca5_en_wraF0soOHIZSqb5ctlvumxL025k=", version 303)
Menu "applications-kmenuedit.menu" not found.
Saving
kf5.kservice.sycoca: ERROR: KSycoca database corruption!
LOAD
kscreen: Primary output changed from KScreen::Output(Id: 638 , Name: "DVI-I-0" ) ( "DVI-I-0" ) to KScreen::Output(Id: 638 , Name: "DVI-I-0" ) ( "DVI-I-0" )
kscreen: Primary output changed from KScreen::Output(Id: 638 , Name: "DVI-I-0" ) ( "DVI-I-0" ) to KScreen::Output(Id: 638 , Name: "DVI-I-0" ) ( "DVI-I-0" )
QQmlComponent: Component is not ready
"file:///run/current-system/sw/share/kcm_kscreen/qml/Output.qml:20 module \"QtGraphicalEffects\" is not installed\n"
Failed to create QMLOutput
QQmlComponent: Component is not ready
"file:///run/current-system/sw/share/kcm_kscreen/qml/Output.qml:20 module \"QtGraphicalEffects\" is not installed\n"
Failed to create QMLOutput
QQmlComponent: Component is not ready
"file:///run/current-system/sw/share/kcm_kscreen/qml/Output.qml:20 module \"QtGraphicalEffects\" is not installed\n"
Failed to create QMLOutput
QQmlComponent: Component is not ready
"file:///run/current-system/sw/share/kcm_kscreen/qml/Output.qml:20 module \"QtGraphicalEffects\" is not installed\n"
Failed to create QMLOutput
QQmlComponent: Component is not ready
"file:///run/current-system/sw/share/kcm_kscreen/qml/Output.qml:20 module \"QtGraphicalEffects\" is not installed\n"
Failed to create QMLOutput
QQmlComponent: Component is not ready
"file:///run/current-system/sw/share/kcm_kscreen/qml/Output.qml:20 module \"QtGraphicalEffects\" is not installed\n"
Failed to create QMLOutput
```

cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12331
