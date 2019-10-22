From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texmaker: use wrapQtAppsHook
Date: Tue, 22 Oct 2019 14:48:56 +0000
Message-ID: <71675.rc337564702@nixpkgs.nixlore.dev>
In-Reply-To: <71675.patch.97f734a4f15f@nixpkgs.nixlore.dev>
References: <71675@nixpkgs.nixlore.dev> <71675.patch.97f734a4f15f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71675#discussion_r337564702
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/texmaker/default.nix b/pkgs/applications/editors/texmaker/default.nix
> @@ -1,6 +1,6 @@
> -{ stdenv, fetchurl, qtbase, qtscript, qmake, zlib, pkgconfig, poppler }:
> +{ stdenv, mkDerivation, fetchurl, qtbase, qtscript, qmake, zlib, pkgconfig, poppler }:

```suggestion
{ lib, mkDerivation, fetchurl, qtbase, qtscript, qmake, zlib, pkgconfig, poppler }:
```
