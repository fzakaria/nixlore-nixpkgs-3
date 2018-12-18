From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gif for cli
Date: Tue, 18 Dec 2018 13:14:24 +0000
Message-ID: <52201.rc242530921@nixpkgs.nixlore.dev>
In-Reply-To: <52201.patch.cf97a0372f50@nixpkgs.nixlore.dev>
References: <52201@nixpkgs.nixlore.dev> <52201.patch.cf97a0372f50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52201#discussion_r242530921
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gif-for-cli/default.nix b/pkgs/tools/misc/gif-for-cli/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, python3Packages, ffmpeg, zlib, libjpeg }:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "gif-for-cli";
> +  version = "unstable-2018-12-15";

commit `9696f25fea2e38499b7c248a3151030c3c68bb00` is from August
