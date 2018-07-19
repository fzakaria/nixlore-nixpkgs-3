From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LibreOffice: theme is not applied & fonts are broken
Date: Thu, 19 Jul 2018 08:11:17 +0000
Message-ID: <43801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43801
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am using KDE, but this issue applies to GNOME as well (just tested it).
I haven't used LibreOffice for a while, and today I started it and saw that:  
![Libreoffice](https://user-images.githubusercontent.com/18467667/42929841-ed6ca3e4-8b43-11e8-98b0-a27139de9db5.png)

![Calc](https://user-images.githubusercontent.com/18467667/42929743-9fcaf474-8b43-11e8-8b9e-b14f72ccb98b.png)
Clearly, libreoffice ignores my QT theme, GTK theme, and font settings.
Previously (a couple of month ago) it was OK, "Breeze" theme from KDE worked, and fonts were applied correctly as well. 

### Steps to reproduce

`nix-shell -p libreoffice --run "libreoffice"`

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.6, NixOS, 18.03.132865.411cc559c05 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.132865.411cc559c05, nixos-18.03-18.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43801
