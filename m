From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotty: init at 0.4.0-RC1
Date: Fri, 10 Nov 2017 13:37:53 +0000
Message-ID: <31478.rc150236132@nixpkgs.nixlore.dev>
In-Reply-To: <31478.patch.e8c8163f336e@nixpkgs.nixlore.dev>
References: <31478@nixpkgs.nixlore.dev> <31478.patch.e8c8163f336e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31478#discussion_r150236132
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scala/dotty.nix b/pkgs/development/compilers/scala/dotty.nix
> @@ -0,0 +1,43 @@
> [...]
> +       Dotty is a platform to try out new language concepts and compiler technologies for Scala.
> +       The focus is mainly on simplification. We remove extraneous syntax (e.g. no XML literals),
> +       and try to boil down Scala’s types into a smaller set of more fundamental constructs.
> +       The theory behind these constructs is researched in DOT, a calculus for dependent object types.
> +    '';
> +    homepage = http://dotty.epfl.ch/;
> +    license = stdenv.lib.licenses.bsd3;
> +    platforms = stdenv.lib.platforms.all;

If you are going to maintain it, add yourself to `lib/maintainers.nix` and to `meta.maintainers` of this derivation.
