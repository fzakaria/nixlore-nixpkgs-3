From: "DerGrumpf" <DerGrumpf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pumpkin: Fix misconfigured source version
Date: Wed, 23 Dec 2026 00:17:01 +0000
Message-ID: <604293.rc5025810510@nixpkgs.nixlore.dev>
In-Reply-To: <604293.rc5014123413@nixpkgs.nixlore.dev>
References: <604293@nixpkgs.nixlore.dev> <604293.rc5014123413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604293#discussion_r5025810510
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223001701.TzQhiA8TZj4gpv4x38BmyFgzT5uhukpXEydTp7Z-J88@z>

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

Its your PR link the Source
