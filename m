From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gcc8: init at 8.1.0
Date: Thu, 03 May 2018 14:20:22 +0000
Message-ID: <39866.rc185814333@nixpkgs.nixlore.dev>
In-Reply-To: <39866.rc185813776@nixpkgs.nixlore.dev>
References: <39866@nixpkgs.nixlore.dev> <39866.rc185813776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39866#discussion_r185814333
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
> @@ -0,0 +1,468 @@
> [...]
> +, enableShared ? true
> +, texinfo ? null
> +, perl ? null # optional, for texi2pod (then pod2man)
> +, gmp, mpfr, libmpc, gettext, which
> +, libelf                      # optional, for link-time optimizations (LTO)
> +, isl ? null # optional, for the Graphite optimization framework.
> +, zlib ? null
> +, pkgconfig ? null

_grabs hatchet_
