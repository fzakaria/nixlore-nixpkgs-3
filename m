From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qjoypad: 4.1.0 -> 4.3.0
Date: Thu, 28 Nov 2019 04:17:06 +0000
Message-ID: <74330.rc351586857@nixpkgs.nixlore.dev>
In-Reply-To: <74330.patch.f0d25fee1158@nixpkgs.nixlore.dev>
References: <74330@nixpkgs.nixlore.dev> <74330.patch.f0d25fee1158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74330#discussion_r351586857
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qjoypad/default.nix b/pkgs/tools/misc/qjoypad/default.nix
> @@ -1,19 +1,18 @@
> -{ stdenv, fetchurl, pkgconfig, libX11, libXtst, qt4 }:
> +{ stdenv, fetchFromGitHub, cmake, pkgconfig, libX11, libXtst, qt5 }:

```suggestion
{ lib, fetchFromGitHub, cmake, pkgconfig, libX11, libXtst, qtbase, qttools, qtx11extras }:
```
