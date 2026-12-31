From: "nyakase" <nyakase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tetrio-plus: add darwin support
Date: Thu, 31 Dec 2026 13:57:07 +0000
Message-ID: <609806.rc5109715537@nixpkgs.nixlore.dev>
In-Reply-To: <609806.rc5109685145@nixpkgs.nixlore.dev>
References: <609806@nixpkgs.nixlore.dev> <609806.rc5109685145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609806#discussion_r5109715537
X-GitHub-Login: nyakase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231135707.OH3dk-g6AoiOft8LUIlAukQvXV5h_C32DiipD8BRjd8@z>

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

I forgot to update the hash... I get it too
