From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gif for cli
Date: Sat, 15 Dec 2018 11:00:04 +0000
Message-ID: <52201.rc241946014@nixpkgs.nixlore.dev>
In-Reply-To: <52201.rc241945996@nixpkgs.nixlore.dev>
References: <52201@nixpkgs.nixlore.dev> <52201.rc241945996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52201#discussion_r241946014
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gif-for-cli/default.nix b/pkgs/tools/misc/gif-for-cli/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub, python3Packages, ffmpeg, zlib, libjpeg }:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "gif-for-cli";

my bad its there now
