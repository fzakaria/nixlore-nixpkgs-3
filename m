From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gif-for-cli: init and pythonPackages.x256: init at 0.0.3
Date: Sat, 15 Dec 2018 10:18:43 +0000
Message-ID: <52178.rc241945019@nixpkgs.nixlore.dev>
In-Reply-To: <52178.rc241943584@nixpkgs.nixlore.dev>
References: <52178@nixpkgs.nixlore.dev> <52178.rc241943584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52178#discussion_r241945019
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

Then use `unstable-YYYY-MM-DD` with the date of the commit you use.
