From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MythTV 29.1 -> 30.0
Date: Sat, 26 Oct 2019 01:20:30 +0000
Message-ID: <71002.rc339280090@nixpkgs.nixlore.dev>
In-Reply-To: <71002.patch.6298195be6af@nixpkgs.nixlore.dev>
References: <71002@nixpkgs.nixlore.dev> <71002.patch.6298195be6af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71002#discussion_r339280090
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mythtv/default.nix b/pkgs/applications/video/mythtv/default.nix
> @@ -1,40 +1,38 @@
> [...]
> -, libXmu , yasm, libuuid, taglib, libtool, autoconf, automake, file, exiv2
> -, linuxHeaders, fetchpatch
> +, perl, pkgconfig , libsamplerate, libbluray, lzo, libX11, libXv, libXrandr, libXvMC, libXinerama, libXxf86vm
> +, libXmu , yasm, libuuid, taglib, libtool, autoconf, automake, file, exiv2, linuxHeaders
> +, libXNVCtrl, enable-xnvctrl ? false
>  }:
>  
>  stdenv.mkDerivation rec {

```suggestion
mkDerivation rec {
```
