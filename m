From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluespec: init at unstable-2020.02.07
Date: Fri, 07 Feb 2020 23:04:12 +0000
Message-ID: <79468.rc376648240@nixpkgs.nixlore.dev>
In-Reply-To: <79468.r355486356@nixpkgs.nixlore.dev>
References: <79468@nixpkgs.nixlore.dev> <79468.r355486356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79468#discussion_r376648240
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bluespec-bsc/default.nix b/pkgs/development/compilers/bluespec-bsc/default.nix
> @@ -0,0 +1,104 @@
> +{ stdenv
> +, fetchFromGitHub
> +, fetchpatch
> +, autoconf
> +, automake
> +, bison
> +, flex

bison and flex are not needed when STP is gone
