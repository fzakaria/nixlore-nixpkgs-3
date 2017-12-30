From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Steam controller userspace driver
Date: Sat, 30 Dec 2017 11:02:34 +0000
Message-ID: <33201.rc159120867@nixpkgs.nixlore.dev>
In-Reply-To: <33201.patch.c3b98dcead1d@nixpkgs.nixlore.dev>
References: <33201@nixpkgs.nixlore.dev> <33201.patch.c3b98dcead1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33201#discussion_r159120867
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libusb1/default.nix b/pkgs/development/python-modules/libusb1/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, lib, buildPythonPackage, fetchPypi, libusb1 }:
> +
> +buildPythonPackage rec {
> +  name = "${pname}-${version}";

name is not needed for `buildPython*`
