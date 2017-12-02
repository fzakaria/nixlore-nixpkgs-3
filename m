From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Support fetching docker images from V2 registries
Date: Sat, 02 Dec 2017 09:07:54 +0000
Message-ID: <32248.rc154491889@nixpkgs.nixlore.dev>
In-Reply-To: <32248.patch.25865688a729@nixpkgs.nixlore.dev>
References: <32248@nixpkgs.nixlore.dev> <32248.patch.25865688a729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32248#discussion_r154491889
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -103952,8 +103952,8 @@ self: {
>       }:
>       mkDerivation {
>         pname = "hocker";
> -       version = "1.0.0";
> -       sha256 = "16indvxpf2zzdkb7hp09zfnn1zkjwc1pcg2560x2vj7x4akh25mv";
> +      version = "1.0.2";

The new version fails its test suite on NixOS: https://nix-cache.s3.amazonaws.com/log/fb2a5pp8l6k1ys5gjvj1djh9r8ba27bk-hocker-1.0.2.drv
