From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune: 1.2.1 -> 1.3.0
Date: Fri, 28 Sep 2018 07:19:40 +0000
Message-ID: <47436.rc221161134@nixpkgs.nixlore.dev>
In-Reply-To: <47436.rc221160428@nixpkgs.nixlore.dev>
References: <47436@nixpkgs.nixlore.dev> <47436.rc221160428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47436#discussion_r221161134
X-GitHub-Login: vbgl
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

The asset that is prepared by the authors for the release is not exactly a snapshot of the source tree. In particular the `%%VERSION%%` placeholder has been replaced by `1.3.0`.
