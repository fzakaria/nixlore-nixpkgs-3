From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccl: add MacOS version
Date: Wed, 28 Feb 2018 06:39:26 +0000
Message-ID: <35981.rc171154150@nixpkgs.nixlore.dev>
In-Reply-To: <35981.patch.fe83139f75f7@nixpkgs.nixlore.dev>
References: <35981@nixpkgs.nixlore.dev> <35981.patch.fe83139f75f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35981#discussion_r171154150
X-GitHub-Login: 7c6f434c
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

I think an «a» has been lost.
