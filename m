From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Wed, 29 Jul 2020 16:27:48 +0000
Message-ID: <75584.rc462429442@nixpkgs.nixlore.dev>
In-Reply-To: <75584.rc462280053@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev> <75584.rc462280053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#discussion_r462429442
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/default.nix b/pkgs/pkgs-lib/default.nix
> @@ -0,0 +1,11 @@
> +# pkgs-lib is for things that should be in lib, but can't beceause
> +# they depend on some packages. This notably is *not* for supporting package
> +# building, instead pkgs/build-support is the place for that.
> +{ lib, pkgs }: {
> +  # setting format types and generators. These would fit in lib/types.nix, but

Done with https://github.com/NixOS/nixpkgs/compare/76e8e4a26fa451bbc1832e0cd599080795227593..83b16885f526d6ab7b39e98159e2b48024f3238c#diff-fa126a2182114f76a8e8df7ed256395d
