From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: 9.12.5-rc4 -> 9.12.5
Date: Mon, 14 Dec 2026 13:06:53 +0000
Message-ID: <602258.rc4913422998@nixpkgs.nixlore.dev>
In-Reply-To: <602258.patch.d3fc38fc42c2@nixpkgs.nixlore.dev>
References: <602258@nixpkgs.nixlore.dev> <602258.patch.d3fc38fc42c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602258#discussion_r4913422998
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214130653.mfab-Mu6gegiXLpa_STJOdp76-6wPJa5_KJRS8fO0v4@z>

> diff --git a/pkgs/development/compilers/ghc/9.12.5.nix b/pkgs/development/compilers/ghc/9.12.5.nix
> @@ -1,5 +1,5 @@
>  import ./common-hadrian.nix {
> -  version = "9.12.4.20261102";
> -  url = "https://downloads.haskell.org/~ghc/9.12.5-rc4/ghc-9.12.4.20261102-src.tar.gz";
> -  sha256 = "sha256-niaQvDc3SV+rjC0vZQ7zCzhS8XtjWcausVimopPjEeA";
> +  version = "9.12.5";
> +  url = "https://downloads.haskell.org/~ghc/9.12.5/ghc-9.12.5-src.tar.gz";
> +  sha256 = "sha256-BuS9s7HvCGbdG7EdbOVxLaHA9UDKf2HRYXBElxxFOcM=";

URL is determined automatically, but defaults to `.tar.xz` for historical reasons (?).

```suggestion
  sha256 = "22862dae9706c1383a4a91a5c1e2e2b00deadea61faaeb84cd199b43177ecc5b";
```
