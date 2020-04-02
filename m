From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmsx: 2017-11-02 -> 0.15.0
Date: Thu, 02 Apr 2020 13:48:07 +0000
Message-ID: <83900.rc402326593@nixpkgs.nixlore.dev>
In-Reply-To: <83900.rc401275728@nixpkgs.nixlore.dev>
References: <83900@nixpkgs.nixlore.dev> <83900.rc401275728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83900#discussion_r402326593
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/openmsx/default.nix b/pkgs/misc/emulators/openmsx/default.nix
> @@ -6,16 +6,17 @@
>  , freetype, tcl, zlib
>  }:
>  
> +with stdenv.lib;

You did not add anything that uses `stdenv.lib` in the commit and the expression must have been evaluating before you added this line. I'm just asking in case you intended something else.
