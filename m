From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeld: 1.9.0 -> 1.9.1 [19.09]
Date: Mon, 07 Oct 2019 21:37:59 +0000
Message-ID: <70657.rc332248883@nixpkgs.nixlore.dev>
In-Reply-To: <70657.rc332243898@nixpkgs.nixlore.dev>
References: <70657@nixpkgs.nixlore.dev> <70657.rc332243898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70657#discussion_r332248883
X-GitHub-Login: jonringer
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

it's for the automatic updates using repology.
Since this is a backport to a stable branch, I feel that it should reflect what is in master, otherwise here is the main link:
https://github.com/NixOS/nixpkgs/issues/61691
