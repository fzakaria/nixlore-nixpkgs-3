From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snakemake: init at 5.2.2
Date: Fri, 31 Aug 2018 03:50:57 +0000
Message-ID: <45828.rc214238888@nixpkgs.nixlore.dev>
In-Reply-To: <45828.patch.d44ff4fe7760@nixpkgs.nixlore.dev>
References: <45828@nixpkgs.nixlore.dev> <45828.patch.d44ff4fe7760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45828#discussion_r214238888
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/snakemake/default.nix b/pkgs/applications/science/misc/snakemake/default.nix
> @@ -0,0 +1,42 @@
> +{ stdenv, fetchurl, python3Packages }:

Does the author of snakemake say this only works on python3? It seems like you could specify python3 in the `top-level/all-packages.nix` instead of making this derivation specific.
