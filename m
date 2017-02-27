From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages: add pyhepmc, graphviz; bump rootpy
Date: Mon, 27 Feb 2017 20:37:12 +0000
Message-ID: <23094.rc103305813@nixpkgs.nixlore.dev>
In-Reply-To: <23094.patch.ac51822ee838@nixpkgs.nixlore.dev>
References: <23094@nixpkgs.nixlore.dev> <23094.patch.ac51822ee838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23094#discussion_r103305813
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -22807,12 +22887,12 @@ in {
> [...]
> -    version = "0.8.3";
> +    version = "0.9.0";
>      name = "rootpy-${version}";
>  
>      src = pkgs.fetchurl {
> -      url = "https://pypi.python.org/packages/d5/40/feddb2c9d1cadfe05d1d9aea1a71be093dc700879c9f6af40a10b1330f34/rootpy-0.8.3.tar.gz";
> -      sha256 = "14q9bhs2a53598571x8yikj68x2iyl6090wbvdrpbwr238799b0z";
> +      url = "https://pypi.python.org/packages/c0/a4/2672dad1920c23375fd8155c8fd7940b7e36fdd3cd018a886420dc6c76d0/rootpy-0.9.0.tar.gz";

Here you could also use `mirror://pypi/r/rootpy/${name}.tar.gz` as a simplification.
