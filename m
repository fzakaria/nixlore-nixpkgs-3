From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Switch to Nix 2.0
Date: Thu, 22 Feb 2018 16:23:31 +0000
Message-ID: <34636.rc170013233@nixpkgs.nixlore.dev>
In-Reply-To: <34636.patch.fab12188b855@nixpkgs.nixlore.dev>
References: <34636@nixpkgs.nixlore.dev> <34636.patch.fab12188b855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34636#discussion_r170013233
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -155,7 +155,7 @@ in rec {
>      name = "nix-1.11.16";
>      src = fetchurl {
>        url = "http://nixos.org/releases/nix/${name}/${name}.tar.xz";
> -      sha256 = "7024d327314bf92c1d3e6cccd944929828a44b24093954036bfb0115a92f5a14";
> +      sha256 = "0ca5782fc37d62238d13a620a7b4bff6a200bab1bd63003709249a776162357c";
>      };
>    }) // { perl-bindings = nixStable; };

Not to nag, but just checking: is this intended to use perl bindings from nixStable (nix 2)?
