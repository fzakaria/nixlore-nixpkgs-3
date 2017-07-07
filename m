From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?xfce4:_Gtk-WARNING_**:_Unable_to_locate_theme_engine_in_module?= =?utf-8?q?=5Fpath:_=E2=80=9Cadwaita=E2=80=9D,?=
Date: Fri, 07 Jul 2017 14:33:11 +0000
Message-ID: <27210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27210
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Warning displayed on terminal in default configuration.
```
Gtk-WARNING **: Unable to locate theme engine in module_path: “adwaita”, 
```

## Workaround
1. Install `gnome3.gnome_themes_standard`
2. Log out
3. Log in

### Steps to reproduce
Run `xfce4-about`


## Technical details
17.03.1482.1b57bf274a (Gorilla)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27210
