From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gif-for-cli: init and pythonPackages.x256: init at 0.0.3
Date: Sat, 15 Dec 2018 09:20:42 +0000
Message-ID: <52178.rc241943582@nixpkgs.nixlore.dev>
In-Reply-To: <52178.r185348521@nixpkgs.nixlore.dev>
References: <52178@nixpkgs.nixlore.dev> <52178.r185348521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52178#discussion_r241943582
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gif-for-cli/default.nix b/pkgs/tools/misc/gif-for-cli/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, python3Packages, ffmpeg, zlib, libjpeg }:
> +
> +python3Packages.buildPythonApplication rec {
> +  name = "gif-for-cli";
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/google/gif-for-cli;
> +    description = "Takes in a GIF, short video, or a query to the Tenor GIF API and converts it to animated ASCII art.";

https://nixos.org/nixos/manual/index.html#sec-nixos-tests
