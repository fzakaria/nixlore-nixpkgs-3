From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add python packages: pyensembl and its dependencies, gffutils, pyBigWig
Date: Sat, 30 May 2020 09:40:09 +0000
Message-ID: <87551.rc432827034@nixpkgs.nixlore.dev>
In-Reply-To: <87551.patch.8efe212fee65@nixpkgs.nixlore.dev>
References: <87551@nixpkgs.nixlore.dev> <87551.patch.8efe212fee65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87551#discussion_r432827034
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7343,6 +7343,27 @@ in {
> [...]
> +
> +  gffutils = callPackage ../development/python-modules/gffutils { };
> +
> +  scikit-plot = callPackage ../development/python-modules/scikit-plot { };
> +
> +  pybedtools = callPackage ../development/python-modules/pybedtools { };
> +
> +  pyBigWig = callPackage ../development/python-modules/pyBigWig { };

normalized names (lowercase and dashes instead of underscores)
