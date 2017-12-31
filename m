From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcvrack: init at 0.5.1
Date: Sun, 31 Dec 2017 01:42:10 +0000
Message-ID: <33132.rc159132312@nixpkgs.nixlore.dev>
In-Reply-To: <33132.rc159115330@nixpkgs.nixlore.dev>
References: <33132@nixpkgs.nixlore.dev> <33132.rc159115330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33132#discussion_r159132312
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/rtmidi/default.nix b/pkgs/development/libraries/audio/rtmidi/default.nix
> @@ -1,14 +1,14 @@
>  { stdenv, fetchFromGitHub, autoconf, automake, libtool, libjack2, alsaLib, pkgconfig }:
>  
>  stdenv.mkDerivation rec {
> -  version = "2.1.1";
> +  version = "3.0.0";

I tried that, but I get "merge conflicts" (dont know why, and where) I'm using nixos stable (17.09 I think). So I can't do these checks I guess
