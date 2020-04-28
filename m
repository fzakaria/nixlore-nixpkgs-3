From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr: Switch to cmake-based build
Date: Tue, 28 Apr 2020 21:42:41 +0000
Message-ID: <86241.rc416941824@nixpkgs.nixlore.dev>
In-Reply-To: <86241.patch.f509255ff75e@nixpkgs.nixlore.dev>
References: <86241@nixpkgs.nixlore.dev> <86241.patch.f509255ff75e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86241#discussion_r416941824
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ilmbase/default.nix b/pkgs/development/libraries/ilmbase/default.nix
> @@ -1,9 +1,14 @@
> -{ stdenv, lib, buildPackages, automake, autoconf, libtool, which,
> -  fetchpatch, openexr }:
> +{
> +  stdenv

this is weird code style
```suggestion
{ stdenv
, buildPackages
```
