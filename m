From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redo-apenwarr: switch to python3 and fix building man
Date: Sun, 22 Mar 2020 18:13:39 +0000
Message-ID: <83134.rc396124134@nixpkgs.nixlore.dev>
In-Reply-To: <83134.rc396115430@nixpkgs.nixlore.dev>
References: <83134@nixpkgs.nixlore.dev> <83134.rc396115430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83134#discussion_r396124134
X-GitHub-Login: ck3d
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

What a coincidence. Thanks, I updated the version, sha256 is still the same.
