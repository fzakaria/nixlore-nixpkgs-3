From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-maps not working
Date: Thu, 21 Jul 2016 09:37:18 +0000
Message-ID: <17143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17143
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On NixOS 16.03 (3beaca99cbf9f185d72584b81a0733a2e1e0b693):

```
$ gnome-maps 

(org.gnome.Maps:896): GLib-GIO-ERROR **: Settings schema 'org.gnome.Evolution.DefaultSources' is not installed

Trace/breakpoint trap
```

On NixOS 16.09pre/master/unstable (afcf3176ec9dcb3fe6d00c7161d592b52a04203c):

```
$ gnome-maps 

(org.gnome.Maps:20593): Gjs-WARNING **: JS ERROR: Error: Requiring WebKit2, version none: Typelib file for namespace 'WebKit2' (any version) not found
@resource:///org/gnome/Maps/js/application.js:29
@resource:///org/gnome/Maps/js/main.js:43
start@resource:///org/gnome/gjs/modules/package.js:176
@/nix/store/8dl7mkqhaw0zqgymn0i7lwqxlcin84vr-gnome-maps-3.20.1/bin/.gnome-maps-wrapped:5

JS_EvaluateScript() failed
```
## Technical details
- System: NixOS with gnome3 desktop

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17143
