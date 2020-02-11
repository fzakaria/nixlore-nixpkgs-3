From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell-updates: get evaluating again
Date: Tue, 11 Feb 2020 07:35:28 +0000
Message-ID: <79789.rc377476965@nixpkgs.nixlore.dev>
In-Reply-To: <79789.patch.33c69f0fe86f@nixpkgs.nixlore.dev>
References: <79789@nixpkgs.nixlore.dev> <79789.patch.33c69f0fe86f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79789#discussion_r377476965
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -2539,6 +2540,7 @@ extra-packages:
>    - patience ^>= 0.1                    # required by chell-0.4.x
>    - persistent >=2.5 && <2.8            # pre-lts-11.x versions neeed by git-annex 6.20180227
>    - persistent-sqlite < 2.7             # pre-lts-11.x versions neeed by git-annex 6.20180227
> +  - prettyprinter == 1.6.1              # required by ghc 8.8.x, and dhall-1.29.0

Is that not the latest version anyway?
