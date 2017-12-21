From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] idris-modules: clarify usage of with-packages
Date: Thu, 21 Dec 2017 17:52:46 +0000
Message-ID: <32925.rc158339000@nixpkgs.nixlore.dev>
In-Reply-To: <32925.patch.f576ce8b065d@nixpkgs.nixlore.dev>
References: <32925@nixpkgs.nixlore.dev> <32925.patch.f576ce8b065d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32925#discussion_r158339000
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/idris-modules/README.md b/pkgs/development/idris-modules/README.md
> @@ -34,6 +34,12 @@ Mostly for internal use.
> [...]
> -only supports a single directory in its library path, you must include
> -all desired libraries here, including `prelude` and `base`.
> \ No newline at end of file
> +Bundle idris together with a list of packages. Example usage:
> +
> +    $ nix-shell -p "idrisPackages.with-packages [ idrisPackages.lightyear ]"
> +
> +Note that you still have to explicitly make the packages available to

try not to write "you"
