From: "cw789" <cw789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocryptfs: 1.6.1 -> 1.7
Date: Mon, 15 Jul 2019 08:38:36 +0000
Message-ID: <64614.rc303333180@nixpkgs.nixlore.dev>
In-Reply-To: <64614.rc303070756@nixpkgs.nixlore.dev>
References: <64614@nixpkgs.nixlore.dev> <64614.rc303070756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64614#discussion_r303333180
X-GitHub-Login: cw789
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

Resolved with 2e793c1e6e86ffb8bcd08ee1309caf3b95f8f740
