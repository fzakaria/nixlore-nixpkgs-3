From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pijul: 0.10.0 -> 0.11.0
Date: Wed, 21 Nov 2018 08:35:27 +0000
Message-ID: <50870.rc235292168@nixpkgs.nixlore.dev>
In-Reply-To: <50870.patch.aad20cf9b35e@nixpkgs.nixlore.dev>
References: <50870@nixpkgs.nixlore.dev> <50870.patch.aad20cf9b35e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50870#discussion_r235292168
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/pijul/default.nix b/pkgs/applications/version-management/pijul/default.nix
> @@ -4,16 +4,16 @@ with rustPlatform;
> [...]
>    };
>  
> -  cargoPatches = [
> -    ./libpijul.patch
> -  ];
> +  # cargoPatches = [
> +  #   ./libpijul.patch
> +  # ];

If the patch is no longer needed, these lines and the file should be removed.
