From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tetrio-plus: add darwin support
Date: Thu, 31 Dec 2026 13:24:21 +0000
Message-ID: <609806.rc5109496229@nixpkgs.nixlore.dev>
In-Reply-To: <609806.patch.430326299d37@nixpkgs.nixlore.dev>
References: <609806@nixpkgs.nixlore.dev> <609806.patch.430326299d37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609806#discussion_r5109496229
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231132421.hnXoEnhrN7LUcI2566egipHnvxVOhEUOu2SBOXEBdEQ@z>

> diff --git a/pkgs/by-name/te/tetrio-desktop/package.nix b/pkgs/by-name/te/tetrio-desktop/package.nix
> @@ -23,9 +23,11 @@ let
>        hash = "sha256-/PYQXtzcIdAdJGycrrRDSsNPmPHehOGdFY2YdVv02Lc=";
>        nativeBuildInputs = [ dpkg ];
>      };
> -    aarch64-darwin = fetchurl {
> +    aarch64-darwin = fetchzip {

`fetchurl` now unused argument probably
