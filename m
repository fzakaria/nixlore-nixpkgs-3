From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redo-apenwarr: switch to python3 and fix building man
Date: Sun, 22 Mar 2020 16:49:58 +0000
Message-ID: <83134.rc396115430@nixpkgs.nixlore.dev>
In-Reply-To: <83134.patch.4c9bd5d52a10@nixpkgs.nixlore.dev>
References: <83134@nixpkgs.nixlore.dev> <83134.patch.4c9bd5d52a10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83134#discussion_r396115430
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/redo-apenwarr/default.nix b/pkgs/development/tools/build-managers/redo-apenwarr/default.nix
> @@ -1,27 +1,16 @@
> [...]
> -    pythonPackages = python27.pkgs;
> -  };
> -in stdenv.mkDerivation rec {
> +}: stdenv.mkDerivation rec {
>  
>    pname = "redo-apenwarr";
> -  version = "0.42";
> +  version = "20200304";

version [0.42a](https://github.com/apenwarr/redo/releases) has just been released. Maybe this is better than going to unstable?
