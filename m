From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gensim: added Gensim 2.1.0 and related tools
Date: Mon, 15 May 2017 14:54:39 +0000
Message-ID: <25804.rc116512680@nixpkgs.nixlore.dev>
In-Reply-To: <25804.patch.590b31e11cfd@nixpkgs.nixlore.dev>
References: <25804@nixpkgs.nixlore.dev> <25804.patch.590b31e11cfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25804#discussion_r116512680
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -31346,6 +31346,17 @@ EOF
> [...]
> +
> +  pyro4 = callPackage ../development/python-modules/pyro4.nix { };
> +
> +  pyemd = callPackage ../development/python-modules/pyemd.nix { };
> +
> +  morfessor = callPackage ../development/python-modules/morfessor.nix { };
> +
> +  gensim = callPackage ../development/python-modules/gensim.nix { };

even though the order of the attributes in this file is a mess, do try to stick to it.
