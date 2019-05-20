From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Package some DNS security tools
Date: Mon, 20 May 2019 04:23:29 +0000
Message-ID: <61714.rc285425476@nixpkgs.nixlore.dev>
In-Reply-To: <61714.patch.870b6e06d322@nixpkgs.nixlore.dev>
References: <61714@nixpkgs.nixlore.dev> <61714.patch.870b6e06d322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61714#discussion_r285425476
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -11426,6 +11426,18 @@ let
>      };
>    };
>  
> +  NetNetmask = buildPerlPackage rec {
> +    name = "Net-Netmask-1.9104";

Might be nice to split the version to help with repology identifying package version etc.
