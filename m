From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.PyChromecast: 2.3.0 -> 2.4.0
Date: Sun, 20 Jan 2019 10:27:37 +0000
Message-ID: <54361.rc249272699@nixpkgs.nixlore.dev>
In-Reply-To: <54361.patch.fd43726ff6d8@nixpkgs.nixlore.dev>
References: <54361@nixpkgs.nixlore.dev> <54361.patch.fd43726ff6d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54361#discussion_r249272699
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pychromecast/default.nix b/pkgs/development/python-modules/pychromecast/default.nix
> @@ -1,19 +1,21 @@
> -{ lib, fetchurl, buildPythonPackage, requests, six, zeroconf, protobuf, casttube }:
> +{ lib, fetchurl, buildPythonPackage, requests, six, zeroconf, protobuf, casttube, isPy3k }:
>  
>  buildPythonPackage rec {
>    pname = "PyChromecast";
> -  version = "2.3.0";
> +  version = "2.4.0";
>    name = pname + "-" + version;

Remove this line.
