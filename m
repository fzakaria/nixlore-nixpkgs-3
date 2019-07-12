From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocryptfs: 1.6.1 -> 1.7
Date: Fri, 12 Jul 2019 17:07:37 +0000
Message-ID: <64614.rc303070756@nixpkgs.nixlore.dev>
In-Reply-To: <64614.patch.dccd1e9d052b@nixpkgs.nixlore.dev>
References: <64614@nixpkgs.nixlore.dev> <64614.patch.dccd1e9d052b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64614#discussion_r303070756
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/gocryptfs/default.nix b/pkgs/tools/filesystems/gocryptfs/default.nix
> @@ -2,7 +2,9 @@
>  { stdenv, buildGoPackage, fetchFromGitHub, openssl, pandoc, pkgconfig }:
>  
>  let
> -  version = "v1.6.1";
> +  pname = "gocryptfs";
> +  version = "1.7";

same as https://github.com/NixOS/nixpkgs/pull/64614/files#r303070660
