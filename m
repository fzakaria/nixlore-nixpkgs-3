From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-maps: add webkitgtk to buildInputs
Date: Fri, 30 Sep 2016 22:32:48 +0000
Message-ID: <19099.c250867514@nixpkgs.nixlore.dev>
In-Reply-To: <19099@nixpkgs.nixlore.dev>
References: <19099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19099#issuecomment-250867514
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It compiles, but when I try to run this application, I get:

```
$ gnome-maps 
(org.gnome.Maps:29131): GLib-GObject-WARNING **: cannot register existing type 'GIRepository'
(org.gnome.Maps:29131): GLib-CRITICAL **: g_once_init_leave: assertion 'result != 0' failed
(org.gnome.Maps:29131): Gjs-WARNING **: JS ERROR: Error: Unsupported type (null), deriving from fundamental (null)
init@resource:///org/gnome/gjs/modules/package.js:155
start@resource:///org/gnome/gjs/modules/package.js:175
@/nix/store/1fv46xvh1jlzcdq604hl44ws99v8lkfx-gnome-maps-3.20.2/bin/.gnome-maps-wrapped:5
JS_EvaluateScript() failed
```
