From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-cabal-hashes: update snapshot to Hackage at 2018-09-12T08:26:27Z
Date: Mon, 17 Sep 2018 23:47:38 +0000
Message-ID: <46803.rc218262060@nixpkgs.nixlore.dev>
In-Reply-To: <46803.patch.fa90e003a370@nixpkgs.nixlore.dev>
References: <46803@nixpkgs.nixlore.dev> <46803.patch.fa90e003a370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46803#discussion_r218262060
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/hackage/default.nix b/pkgs/data/misc/hackage/default.nix
> @@ -1,6 +1,6 @@
>  { fetchurl }:
>  
>  fetchurl {
> -  url = "https://github.com/commercialhaskell/all-cabal-hashes/archive/22cb611adaf63739fc7e3956d83d450154ec766b.tar.gz";
> -  sha256 = "0wxggabwz8qs2hmnr3k3iwy9rmvicx4a1n22l7f6krk1hym5bkpl";
> +  url = "https://github.com/commercialhaskell/all-cabal-hashes/archive/e44c7d34b0e57883da9cc0e09b0b5de3b065fe98.tar.gz";

It's kind of sad that we assume this GitHub rev archive won't ever change :-)
