From: "valebes" <valebes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rsClock: init at 0.1.0
Date: Mon, 26 Aug 2019 11:56:28 +0000
Message-ID: <67467.rc317569510@nixpkgs.nixlore.dev>
In-Reply-To: <67467.rc317553290@nixpkgs.nixlore.dev>
References: <67467@nixpkgs.nixlore.dev> <67467.rc317553290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67467#discussion_r317569510
X-GitHub-Login: valebes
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

Ok, thanks :-)
