From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkwave: build with gtk3
Date: Sun, 15 Dec 2019 00:17:07 +0000
Message-ID: <75657.rc357945556@nixpkgs.nixlore.dev>
In-Reply-To: <75657.patch.ac1a5ac2dbe6@nixpkgs.nixlore.dev>
References: <75657@nixpkgs.nixlore.dev> <75657.patch.ac1a5ac2dbe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75657#discussion_r357945556
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/gtkwave/default.nix b/pkgs/applications/science/electronics/gtkwave/default.nix
> @@ -1,18 +1,23 @@
> -{stdenv, fetchurl, gtk2, gperf, pkgconfig, bzip2, tcl, tk, judy, xz}:
> +{stdenv, fetchurl, gtk3, gperf, pkgconfig, bzip2, tcl, tk, judy, xz}:

```suggestion
{ stdenv, fetchurl, gtk3, gperf, pkgconfig, bzip2, tcl, tk, judy, xz }:
```
