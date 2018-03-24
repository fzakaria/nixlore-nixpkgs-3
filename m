From: "thall" <thall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to start kde
Date: Sat, 24 Mar 2018 02:03:38 +0000
Message-ID: <37720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37720
X-GitHub-Login: thall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After login, the screen is just white while trying to start kde.


### Steps to reproduce
rebuild nixos --upgrade with channel nixos https://nixos.org/channels/nixos-unstable-small

```
Mar 24 02:46:06 nixos xsession[941]: powerdevil: Policy Agent prevention: on
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Cannot mix incompatible Qt library (version 0x50a00) with this library (version 0x50a01)
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Service started, version:
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Cleaning up...
Mar 24 02:46:06 nixos xsession[941]: KActivities: FATAL ERROR: Failed to contact the activity manager daemon
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Config timer connecting...
Mar 24 02:46:06 nixos xsession[941]: powerdevil: Policy Agent prevention: on
Mar 24 02:46:06 nixos display-manager[782]: (WW) NVIDIA(0): Suspend swap group failed.
Mar 24 02:46:06 nixos display-manager[782]: (WW) NVIDIA(0): Resume swap group failed.
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Setting the name of  0x105bac0  to  "org.kde.ActivityManager.Resources.Scoring"
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Creating directory:  "/home/thall/.local/share/kactivitymanagerd/resources/"
Mar 24 02:46:06 nixos display-manager[782]: (WW) NVIDIA(0): Suspend swap group failed.
Mar 24 02:46:06 nixos display-manager[782]: (WW) NVIDIA(0): Resume swap group failed.
Mar 24 02:46:06 nixos display-manager[782]: (WW) NVIDIA(0): Suspend swap group failed.
Mar 24 02:46:06 nixos display-manager[782]: (WW) NVIDIA(0): Resume swap group failed.
Mar 24 02:46:06 nixos display-manager[782]: (WW) NVIDIA(0): Suspend swap group failed.
Mar 24 02:46:06 nixos display-manager[782]: (WW) NVIDIA(0): Resume swap group failed.
Mar 24 02:46:06 nixos display-manager[782]: (WW) NVIDIA(0): Suspend swap group failed.
Mar 24 02:46:06 nixos display-manager[782]: (WW) NVIDIA(0): Resume swap group failed.
Mar 24 02:46:06 nixos display-manager[782]: (WW) NVIDIA(0): Suspend swap group failed.
Mar 24 02:46:06 nixos display-manager[782]: (WW) NVIDIA(0): Resume swap group failed.
Mar 24 02:46:06 nixos display-manager[782]: (WW) NVIDIA(0): Suspend swap group failed.
Mar 24 02:46:06 nixos display-manager[782]: (WW) NVIDIA(0): Resume swap group failed.
Mar 24 02:46:06 nixos display-manager[782]: (WW) NVIDIA(0): Suspend swap group failed.
Mar 24 02:46:06 nixos display-manager[782]: (WW) NVIDIA(0): Resume swap group failed.
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Cannot mix incompatible Qt library (version 0x50a00) with this library (version 0x50a01)
Mar 24 02:46:06 nixos xsession[941]: KActivities: FATAL ERROR: Failed to contact the activity manager daemon
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Service started, version:
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Cleaning up...
Mar 24 02:46:06 nixos xsession[941]: WARNING: Cannot find style "org.kde.desktop" - fallback: "/nix/store/sz1x27b7v0hvlyg0cjzf73fl60p88mmp-system-path/lib/qt-5.10/qml/QtQuick/Controls/Styles/Desktop"
Mar 24 02:46:06 nixos display-manager[782]: (WW) NVIDIA(0): Suspend swap group failed.
Mar 24 02:46:06 nixos display-manager[782]: (WW) NVIDIA(0): Resume swap group failed.
Mar 24 02:46:06 nixos display-manager[782]: (WW) NVIDIA(0): Suspend swap group failed.
Mar 24 02:46:06 nixos display-manager[782]: (WW) NVIDIA(0): Resume swap group failed.
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Config timer connecting...
Mar 24 02:46:06 nixos xsession[941]: powerdevil: Policy Agent prevention: on
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Setting the name of  0x7d8f20  to  "org.kde.ActivityManager.Resources.Scoring"
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Creating directory:  "/home/thall/.local/share/kactivitymanagerd/resources/"
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Cannot mix incompatible Qt library (version 0x50a00) with this library (version 0x50a01)
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Service started, version:
Mar 24 02:46:06 nixos xsession[941]: KActivities: FATAL ERROR: Failed to contact the activity manager daemon
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Cleaning up...
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Config timer connecting...
Mar 24 02:46:06 nixos xsession[941]: powerdevil: Policy Agent prevention: on
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Setting the name of  0x1077ac0  to  "org.kde.ActivityManager.Resources.Scoring"
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Creating directory:  "/home/thall/.local/share/kactivitymanagerd/resources/"
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Cannot mix incompatible Qt library (version 0x50a00) with this library (version 0x50a01)
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Service started, version:
Mar 24 02:46:06 nixos xsession[941]: KActivities: FATAL ERROR: Failed to contact the activity manager daemon
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Cleaning up...
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Config timer connecting...
Mar 24 02:46:06 nixos xsession[941]: powerdevil: Policy Agent prevention: on
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Setting the name of  0xeedc50  to  "org.kde.ActivityManager.Resources.Scoring"
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Creating directory:  "/home/thall/.local/share/kactivitymanagerd/resources/"
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Cannot mix incompatible Qt library (version 0x50a00) with this library (version 0x50a01)
Mar 24 02:46:06 nixos xsession[941]: KActivities: FATAL ERROR: Failed to contact the activity manager daemon
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Service started, version:
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Cleaning up...
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Config timer connecting...
Mar 24 02:46:06 nixos xsession[941]: powerdevil: Policy Agent prevention: on
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Setting the name of  0x2107be0  to  "org.kde.ActivityManager.Resources.Scoring"
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Creating directory:  "/home/thall/.local/share/kactivitymanagerd/resources/"
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Cannot mix incompatible Qt library (version 0x50a00) with this library (version 0x50a01)
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Service started, version:
Mar 24 02:46:06 nixos xsession[941]: KActivities: FATAL ERROR: Failed to contact the activity manager daemon
Mar 24 02:46:06 nixos org.kde.ActivityManager[956]: Cleaning up...
...
```

ActivityManger repeat it self until stoped.
## Technical details

But this is from the working version, the upgraded version i fail to login into.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.17, NixOS, 18.03pre127125.030badc427f (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.09pre133242.64a1fd6c690"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37720
