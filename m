From: "elts" <elts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccl: add MacOS version
Date: Wed, 28 Feb 2018 08:28:12 +0000
Message-ID: <35981.rc171170475@nixpkgs.nixlore.dev>
In-Reply-To: <35981.rc171154150@nixpkgs.nixlore.dev>
References: <35981@nixpkgs.nixlore.dev> <35981.rc171154150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35981#discussion_r171170475
X-GitHub-Login: elts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ccl/default.nix b/pkgs/development/compilers/ccl/default.nix
> @@ -21,7 +21,19 @@ let
> [...]
> +    };
> +    i686-darwin = {
> +      arch = "darwinx86";
> +      sha256 = x86_64-darwin.sha256;
> +      runtime = "dx86cl";
> +      kernel = "darwinx8632";
> +    };
> +    rmv6l-linux = armv7l-linux;

Ohh, true :-(. Fixed it.
