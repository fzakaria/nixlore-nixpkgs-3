From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urweb: 20170105 -> 20170720
Date: Sun, 06 Aug 2017 03:08:17 +0000
Message-ID: <27973.rc131533554@nixpkgs.nixlore.dev>
In-Reply-To: <27973.patch.b769a941533f@nixpkgs.nixlore.dev>
References: <27973@nixpkgs.nixlore.dev> <27973.patch.b769a941533f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27973#discussion_r131533554
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/urweb/default.nix b/pkgs/development/compilers/urweb/default.nix
> @@ -4,11 +4,11 @@
> [...]
>    name = "urweb-${version}";
> -  version = "20170105";
> +  version = "20170720";
>  
>    src = fetchurl {
>      url = "http://www.impredicative.com/ur/${name}.tgz";
> -    sha256 = "2ad3aea2c4851c9b18f752d38c7127af8293fbbbbdb3dd06b73a4603fe399b67";
> +    sha256 = "17qh9mcmlhbv6r52yij8l9ik7j7x6x7c09lf6pznnbdh4sf8p5wb";

Huh - I'm slightly confused that the sha256 is short, but it works.  (I got this using my usual hack of attempting to build it and copying it from the "wrong hash" error message.)
