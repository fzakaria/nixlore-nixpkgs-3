From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-direnv: init at 1.0.0
Date: Sun, 10 May 2020 18:10:14 +0000
Message-ID: <87475.rc422679531@nixpkgs.nixlore.dev>
In-Reply-To: <87475.rc422638852@nixpkgs.nixlore.dev>
References: <87475@nixpkgs.nixlore.dev> <87475.rc422638852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87475#discussion_r422679531
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nix-direnv/default.nix b/pkgs/tools/misc/nix-direnv/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, fetchFromGitHub, gnugrep, nix }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "nix-direnv";
> +  version = "1.0.0";

I fixed the commit message. Thank you for checking @bjornfor.
