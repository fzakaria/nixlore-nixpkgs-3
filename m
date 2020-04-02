From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmsx: 2017-11-02 -> 0.15.0
Date: Thu, 02 Apr 2020 11:36:15 +0000
Message-ID: <83900.rc402245563@nixpkgs.nixlore.dev>
In-Reply-To: <83900.rc401275728@nixpkgs.nixlore.dev>
References: <83900@nixpkgs.nixlore.dev> <83900.rc401275728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83900#discussion_r402245563
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/openmsx/default.nix b/pkgs/misc/emulators/openmsx/default.nix
> @@ -6,16 +6,17 @@
>  , freetype, tcl, zlib
>  }:
>  
> +with stdenv.lib;

Why would it be redundant? Not using it as an argument, but I always imported `stdenv.lib` in my scripts, in order to populate `meta` and other stuff.
