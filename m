From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio3: 3.1.2 -> 3.1.3
Date: Sat, 28 Mar 2020 02:15:54 +0000
Message-ID: <82635.rc399606911@nixpkgs.nixlore.dev>
In-Reply-To: <82635.rc398330228@nixpkgs.nixlore.dev>
References: <82635@nixpkgs.nixlore.dev> <82635.rc398330228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82635#discussion_r399606911
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
> @@ -1,17 +1,16 @@
> -{ fetchurl, bitwig-studio1, pulseaudio, xorg }:
> +{ stdenv, fetchurl, bitwig-studio2, xorg, ... }:
>  
> -bitwig-studio1.overrideAttrs (oldAttrs: rec {
> +bitwig-studio2.overrideAttrs (oldAttrs: rec {

Makes sense. Will have a look at it, but the old versions won't be updated anymore. At least that is what the business model of bitwig says.
