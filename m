From: "akru" <akru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btcdeb: init at 0.2.19
Date: Tue, 25 Feb 2020 15:46:56 +0000
Message-ID: <79698.rc383964197@nixpkgs.nixlore.dev>
In-Reply-To: <79698.rc383945320@nixpkgs.nixlore.dev>
References: <79698@nixpkgs.nixlore.dev> <79698.rc383945320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79698#discussion_r383964197
X-GitHub-Login: akru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/btcdeb/default.nix b/pkgs/applications/blockchains/btcdeb/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, autoreconfHook
> +, pkgconfig
> +, openssl
> +}:
> +
> +with stdenv.lib;
> +stdenv.mkDerivation rec{
> +  name = "${pname}-${version}";

Fixed
