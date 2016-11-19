From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: change default to `python3`
Date: Sat, 19 Nov 2016 10:09:20 +0000
Message-ID: <19626.rc88776921@nixpkgs.nixlore.dev>
In-Reply-To: <19626@nixpkgs.nixlore.dev>
References: <19626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19626#discussion_r88776921
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside/apiextractor.nix b/pkgs/development/python-modules/pyside/apiextractor.nix
> @@ -1,7 +1,7 @@
>  { stdenv, fetchurl, cmake, libxml2, libxslt, python, sphinx, qt4 }:
>  
>  stdenv.mkDerivation {
> -  name = "${python.libPrefix}-pyside-apiextractor-0.10.10";

reminder to self: this isn't correct yet.
