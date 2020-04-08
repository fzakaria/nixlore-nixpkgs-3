From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update biblesync+sword
Date: Wed, 08 Apr 2020 18:42:31 +0000
Message-ID: <84631.rc405736387@nixpkgs.nixlore.dev>
In-Reply-To: <84631.rc404992645@nixpkgs.nixlore.dev>
References: <84631@nixpkgs.nixlore.dev> <84631.rc404992645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84631#discussion_r405736387
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sword/default.nix b/pkgs/development/libraries/sword/default.nix
> @@ -1,13 +1,14 @@
>  { stdenv, fetchurl, pkgconfig, icu, clucene_core, curl }:
>  
> +with stdenv.lib;

>  prevents from running some checks 

How, exactly?

If it is a problem, then I will abolish `with` at all.
