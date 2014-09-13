From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Zed and nodewebkit
Date: Sat, 13 Sep 2014 08:39:10 +0000
Message-ID: <4059.c55485736@nixpkgs.nixlore.dev>
In-Reply-To: <4059@nixpkgs.nixlore.dev>
References: <4059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4059#issuecomment-55485736
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean this:

```
{ stdenv, buildEnv, fetchgit, xlibs, glib, gtk2, atk, pango, gdk_pixbuf,
  cairo, freetype, fontconfig, nss, nspr, gnome, alsaLib, expat, dbus, udev,
  makeWrapper, writeScript, fetchurl, zip, pkgs, node_webkit }:
```
