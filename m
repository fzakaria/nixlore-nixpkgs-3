From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gensim: added Gensim 2.1.0 and related tools
Date: Mon, 15 May 2017 14:53:34 +0000
Message-ID: <25804.rc116512386@nixpkgs.nixlore.dev>
In-Reply-To: <25804.r38138174@nixpkgs.nixlore.dev>
References: <25804@nixpkgs.nixlore.dev> <25804.r38138174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25804#discussion_r116512386
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyro4.nix b/pkgs/development/python-modules/pyro4.nix
> @@ -0,0 +1,54 @@
> [...]
> +, fetchPypi
> +, python
> +, serpent
> +, dill
> +, msgpack
> +, six
> +}:
> +with rec{

use `let ... in` instead
