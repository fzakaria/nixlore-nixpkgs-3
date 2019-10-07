From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeld: 1.9.0 -> 1.9.1 [19.09]
Date: Mon, 07 Oct 2019 21:28:28 +0000
Message-ID: <70657.rc332245290@nixpkgs.nixlore.dev>
In-Reply-To: <70657.rc332243898@nixpkgs.nixlore.dev>
References: <70657@nixpkgs.nixlore.dev> <70657.rc332243898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70657#discussion_r332245290
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/babeld/default.nix b/pkgs/tools/networking/babeld/default.nix
> @@ -1,11 +1,11 @@
>  { stdenv, fetchurl }:
>  
>  stdenv.mkDerivation rec {
> -  name = "babeld-1.9.0";
> +  name = "babeld-1.9.1";

Do you have a link where I can read up on the `pname` thing?
