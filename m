From: "rawkode" <rawkode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wavebox: 4.5.3 -> 4.5.5
Date: Tue, 11 Dec 2018 12:15:55 +0000
Message-ID: <51865.rc240585880@nixpkgs.nixlore.dev>
In-Reply-To: <51865.rc240583426@nixpkgs.nixlore.dev>
References: <51865@nixpkgs.nixlore.dev> <51865.rc240583426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51865#discussion_r240585880
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wavebox/default.nix b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
> @@ -1,16 +1,17 @@
> -{ stdenv, fetchurl, makeDesktopItem, makeWrapper, autoPatchelfHook
> -, xorg, gtk2, gtk3 , gnome2, gnome3, nss, alsaLib, udev, libnotify, xdg_utils }:
> +{ alsaLib, autoPatchelfHook, fetchurl, gtk3, libnotify,
> +  makeDesktopItem, makeWrapper, nss, stdenv, udev, xdg_utils,
> +  xorg }:

Apologies, @alyssais. Hopefully that's inline with the manual now :+1:
