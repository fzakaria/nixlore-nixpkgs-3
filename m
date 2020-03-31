From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add BLAS/LAPACK switching mechanism
Date: Tue, 31 Mar 2020 21:02:30 +0000
Message-ID: <83888.rc401213384@nixpkgs.nixlore.dev>
In-Reply-To: <83888.patch.1c8aba83340b@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev> <83888.patch.1c8aba83340b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888#discussion_r401213384
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides.nix b/pkgs/development/tools/poetry2nix/poetry2nix/overrides.nix
> @@ -275,20 +275,16 @@ self: super:
>      old:
>        let
>          blas = old.passthru.args.blas or pkgs.openblasCompat;

cc @adisbladis for the poetry2nix repo
