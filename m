From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upwork: init at 5.3.3-883
Date: Thu, 16 Apr 2020 19:33:37 +0000
Message-ID: <85396.rc409800160@nixpkgs.nixlore.dev>
In-Reply-To: <85396.patch.46ad12eb72d9@nixpkgs.nixlore.dev>
References: <85396@nixpkgs.nixlore.dev> <85396.patch.46ad12eb72d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85396#discussion_r409800160
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/upwork/default.nix b/pkgs/applications/misc/upwork/default.nix
> @@ -0,0 +1,55 @@
> +{ stdenv, fetchurl, dpkg, wrapGAppsHook, autoPatchelfHook
> +, alsaLib, atk, at-spi2-atk, at-spi2-core, cairo, cups, dbus, expat, fontconfig, freetype
> +, gdk-pixbuf, glib, gtk3, libnotify, libX11, libXcomposite, libXcursor, libXdamage, libuuid
> +, libXext, libXfixes, libXi, libXrandr, libXrender, libXtst, nspr, nss, libxcb
> +, pango, systemd, libXScrnSaver, libcxx, libpulseaudio }:
> +
> +stdenv.mkDerivation rec {
> +  name = "upwork-${version}";

```suggestion
  pname = "upwork";
```
