From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add a few knobs and make config YAML
Date: Sat, 21 Apr 2018 20:52:13 +0000
Message-ID: <39304.rc183219013@nixpkgs.nixlore.dev>
In-Reply-To: <39304.patch.3e3b5895ca20@nixpkgs.nixlore.dev>
References: <39304@nixpkgs.nixlore.dev> <39304.patch.3e3b5895ca20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39304#discussion_r183219013
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/remarshal/default.nix b/pkgs/development/tools/remarshal/default.nix
> @@ -1,6 +1,6 @@
> -{ stdenv, pythonPackages, fetchFromGitHub }:
> +{ stdenv, python3Packages, fetchFromGitHub }:
>  
> -pythonPackages.buildPythonApplication rec {
> +python3Packages.buildPythonApplication rec {
>    name = "remarshal-${version}";

`pname`
