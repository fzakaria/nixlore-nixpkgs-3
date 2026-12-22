From: "DerGrumpf" <DerGrumpf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pumpkin: Fix misconfigured source version
Date: Tue, 22 Dec 2026 08:41:35 +0000
Message-ID: <604293.rc5014129348@nixpkgs.nixlore.dev>
In-Reply-To: <604293.patch.59d9608863a6@nixpkgs.nixlore.dev>
References: <604293@nixpkgs.nixlore.dev> <604293.patch.59d9608863a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604293#discussion_r5014129348
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222084135.Tmkt-Vd0f8EFggZm7YfoWexFW9fjgJ3dFtaraApoK5U@z>

> diff --git a/pkgs/by-name/pu/pumpkin/package.nix b/pkgs/by-name/pu/pumpkin/package.nix
> @@ -16,41 +33,39 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    zstd
> +  ];
>  
>    cargoBuildFlags = [
>      "--package"
>      "pumpkin"
>    ];
> -  cargoTestFlags = [

Why is this removed?
