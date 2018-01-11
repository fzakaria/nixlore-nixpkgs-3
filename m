From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.27.2 -> 1.28.0
Date: Thu, 11 Jan 2018 11:15:15 +0000
Message-ID: <33584.rc160927302@nixpkgs.nixlore.dev>
In-Reply-To: <33584.patch.6956d66eaf58@nixpkgs.nixlore.dev>
References: <33584@nixpkgs.nixlore.dev> <33584.patch.6956d66eaf58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33584#discussion_r160927302
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
> @@ -27,35 +27,20 @@ let
>  in
>  
>  stdenv.mkDerivation rec {
> -  name = "busybox-1.27.2";
> +  name = "busybox-1.28.0";

All of the security patches that you removed are in this release. So nothing to worry here :+1:
