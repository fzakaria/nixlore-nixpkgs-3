From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tetrio-plus: add darwin support
Date: Thu, 31 Dec 2026 13:52:44 +0000
Message-ID: <609806.rc5109685145@nixpkgs.nixlore.dev>
In-Reply-To: <609806.patch.430326299d37@nixpkgs.nixlore.dev>
References: <609806@nixpkgs.nixlore.dev> <609806.patch.430326299d37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609806#discussion_r5109685145
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231135244.WEHIqKFnLXYtzR4baBaZ92BeXajaLDFoAQrHdjnxoR8@z>

> diff --git a/pkgs/by-name/te/tetrio-desktop/package.nix b/pkgs/by-name/te/tetrio-desktop/package.nix
> @@ -23,9 +22,15 @@ let
>        hash = "sha256-/PYQXtzcIdAdJGycrrRDSsNPmPHehOGdFY2YdVv02Lc=";
>        nativeBuildInputs = [ dpkg ];
>      };
> -    aarch64-darwin = fetchurl {
> +    aarch64-darwin = fetchzip {
>        url = "https://tetr.io/about/desktop/builds/${version}/TETR.IO%20Setup%20arm64.dmg";
> -      hash = "sha256-muqL1GUM27XdPzeFpYfOjXvuD7V0i5RsIMcxb3nmwm8=";
> +      hash = "sha256-pwE18m37v6jTkg738Yy2S2Fo4b6ThiCKS8SrE8zRwhI=";

i'm getting `sha256-KDWE+cizUwH6nZeu4gUYrqZnqwu1AaddKFjObHF+yus=` on aarch64-darwin too
