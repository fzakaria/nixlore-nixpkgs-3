From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc9103DebianBinary: init
Date: Fri, 25 Dec 2026 17:23:59 +0000
Message-ID: <607234.rc5056274447@nixpkgs.nixlore.dev>
In-Reply-To: <607234.rc5055521670@nixpkgs.nixlore.dev>
References: <607234@nixpkgs.nixlore.dev> <607234.rc5055521670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607234#discussion_r5056274447
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225172359.QPN2wd4-8sKMXgG-6OcA8mcIO1Q6MQNlF1j5jq8GxNg@z>

> diff --git a/pkgs/development/compilers/ghc/9.10.3-debian-binary.nix b/pkgs/development/compilers/ghc/9.10.3-debian-binary.nix
> @@ -0,0 +1,357 @@
> [...]
> +      ];
> +    };
> +    powerpc64-linux = {
> +      toolPrefix = "powerpc64-linux-gnu-";
> +      src = {
> +        urls = [
> +          "https://deb.debian.org/debian/pool/main/g/ghc/ghc_9.10.3-4_ppc64el.deb"
> +          "https://snapshot.debian.org/archive/debian/20261225T123334Z/pool/main/g/ghc/ghc_9.10.3-4_ppc64el.deb"

> Please stick to `ftp.ports.debian.org/debian-ports/pool-ppc64` for the live URL, and `snapshot.debian.org/archive/debian-ports/<timestamp>/pool-ppc64` for the longer-living one.

Done.
