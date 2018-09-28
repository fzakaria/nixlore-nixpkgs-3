From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune: 1.2.1 -> 1.3.0
Date: Fri, 28 Sep 2018 07:15:54 +0000
Message-ID: <47436.rc221160428@nixpkgs.nixlore.dev>
In-Reply-To: <47436.patch.d4ba6c0bc424@nixpkgs.nixlore.dev>
References: <47436@nixpkgs.nixlore.dev> <47436.patch.d4ba6c0bc424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47436#discussion_r221160428
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/dune/default.nix b/pkgs/development/tools/ocaml/dune/default.nix
> @@ -1,26 +1,26 @@
> [...]
> -  version = "1.2.1";
> -  src = fetchFromGitHub {
> -    owner = "ocaml";
> -    repo = "dune";
> -    rev = "${version}";
> -    sha256 = "14m5zg1b6d0y03c5qsmqmwiwz2h0iys02rlgn6kzm519ck679bkq";
> +  version = "1.3.0";
> +  src = fetchurl {

Why not fetchFromGitHub?
