From: "aptlin" <aptlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gensim: added Gensim 2.1.0 and related tools
Date: Mon, 15 May 2017 15:27:02 +0000
Message-ID: <25804.rc116522117@nixpkgs.nixlore.dev>
In-Reply-To: <25804.rc116512680@nixpkgs.nixlore.dev>
References: <25804@nixpkgs.nixlore.dev> <25804.rc116512680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25804#discussion_r116522117
X-GitHub-Login: aptlin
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

@FRidh, do you want me to order them alphabetically? They are in the order of the commits. Unfortunately, I did not know all the missing dependencies at the beginning, so I propose to leave the order as it is now.
