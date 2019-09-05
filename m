From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postman: 7.0.7 -> 7.6.0
Date: Thu, 05 Sep 2019 20:43:17 +0000
Message-ID: <67115.rc321472332@nixpkgs.nixlore.dev>
In-Reply-To: <67115.patch.e4c243d6a0cc@nixpkgs.nixlore.dev>
References: <67115@nixpkgs.nixlore.dev> <67115.patch.e4c243d6a0cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67115#discussion_r321472332
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
> @@ -1,20 +1,22 @@
> -{ stdenv, lib, gnome2, fetchurl, pkgs, xorg, makeWrapper, makeDesktopItem }:
> +{ stdenv, fetchurl, makeWrapper, makeDesktopItem, wrapGAppsHook

```suggestion
{ stdenv, fetchurl, makeDesktopItem, wrapGAppsHook
```
