From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.pandoc-crossref: downgrade to latest working
Date: Thu, 20 Feb 2020 07:44:16 +0000
Message-ID: <80556.rc381828762@nixpkgs.nixlore.dev>
In-Reply-To: <80556.rc381632633@nixpkgs.nixlore.dev>
References: <80556@nixpkgs.nixlore.dev> <80556.rc381632633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80556#discussion_r381828762
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -1539,6 +1539,7 @@ default-package-overrides:
>    - palette ==0.3.0.2
>    - pandoc ==2.7.3
>    - pandoc-citeproc ==0.16.2
> +  - pandoc-crossref ==0.3.4.2

Sorry, I didn't notice. Done.

I don't know the process: should I just open an issue in [commercialhaskell/stackage](https://github.com/commercialhaskell/stackage)?
