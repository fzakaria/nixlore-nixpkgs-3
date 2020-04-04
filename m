From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmsx: 2017-11-02 -> 0.15.0
Date: Sat, 04 Apr 2020 19:55:23 +0000
Message-ID: <83900.rc403510184@nixpkgs.nixlore.dev>
In-Reply-To: <83900.rc401275728@nixpkgs.nixlore.dev>
References: <83900@nixpkgs.nixlore.dev> <83900.rc401275728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83900#discussion_r403510184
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

Ah, yes. I intended to translate the lines, but I forgot to eliminate one of them.

I will fix it.
