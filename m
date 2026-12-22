From: "DerGrumpf" <DerGrumpf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pumpkin: Fix misconfigured source version
Date: Tue, 22 Dec 2026 08:41:12 +0000
Message-ID: <604293.rc5014123413@nixpkgs.nixlore.dev>
In-Reply-To: <604293.patch.59d9608863a6@nixpkgs.nixlore.dev>
References: <604293@nixpkgs.nixlore.dev> <604293.patch.59d9608863a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604293#discussion_r5014123413
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222084112.9U-GDWW8PDRxg8dggsylIzjazlIs42X0nqM_lfZTGFY@z>

> diff --git a/pkgs/by-name/pu/pumpkin/package.nix b/pkgs/by-name/pu/pumpkin/package.nix
> @@ -1,12 +1,29 @@
> [...]
> +  aws-lc,
>    pkg-config,
>    zstd,
>    nix-update-script,
>    nixosTests,
>  }:
> +let
> +  # As per the Pumpkin flake.nix:

Link the Source.
