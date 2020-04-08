From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 02:06:49 +0000
Message-ID: <84122.rc405216665@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405216665
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/jquery.nix b/nixos/lib/testing/jquery.nix
> @@ -5,16 +5,17 @@ with stdenv.lib;
> [...]
> -    fetchurl {
> -      url = "http://code.jquery.com/${name}.js";
> -      sha256 = "1v956yf5spw0156rni5z77hzqwmby7ajwdcd6mkhb6zvl36awr90";
> -    };
> +      fetchurl {
> +        url = "http://code.jquery.com/${name}.js";
> +        sha256 = "1v956yf5spw0156rni5z77hzqwmby7ajwdcd6mkhb6zvl36awr90";
> +      };

It appears that the indentation happened because the `if` expanded.
