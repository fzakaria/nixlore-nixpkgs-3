From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rsClock: init at 0.1.0
Date: Mon, 26 Aug 2019 10:58:52 +0000
Message-ID: <67467.rc317553290@nixpkgs.nixlore.dev>
In-Reply-To: <67467.patch.595b7d808d70@nixpkgs.nixlore.dev>
References: <67467@nixpkgs.nixlore.dev> <67467.patch.595b7d808d70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67467#discussion_r317553290
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rsclock/default.nix b/pkgs/applications/misc/rsclock/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, rustPlatform, fetchFromGitHub }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname= "rsClock";
> +  version= "0.1.0";

Please be consistent with spacing and include a space on both sides of `=`.
