From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc9103DebianBinary: init
Date: Fri, 25 Dec 2026 14:24:59 +0000
Message-ID: <607234.rc5055521670@nixpkgs.nixlore.dev>
In-Reply-To: <607234.patch.4c7f6897ddbb@nixpkgs.nixlore.dev>
References: <607234@nixpkgs.nixlore.dev> <607234.patch.4c7f6897ddbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607234#discussion_r5055521670
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225142459.oj6DH_sVRLDcR4le-dWWQTpeBoYkYkIRsda2YbGlspo@z>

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

I'm confused why this suddenly has an `el` suffix - is this still the same?
