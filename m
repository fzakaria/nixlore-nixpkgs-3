From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sage: 8.6 -> 8.7
Date: Sat, 13 Apr 2019 20:03:09 +0000
Message-ID: <54690.rc275130593@nixpkgs.nixlore.dev>
In-Reply-To: <54690.patch.1f643b9c4915@nixpkgs.nixlore.dev>
References: <54690@nixpkgs.nixlore.dev> <54690.patch.1f643b9c4915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54690#discussion_r275130593
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1914,6 +1916,18 @@ in {
> [...]
> +      version = "2.1a4";
> +      src = pkgs.fetchFromGitHub {
> +        owner = "aleaxit";
> +        repo = "gmpy";
> +        rev = "gmpy2-${version}";
> +        sha256 = "1wg4w4q2l7n26ksrdh4rwqmifgfm32n7x29cgdvmmbv5lmilb5hz";
> +      };
> +    });

This is no longer needed.
