From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unbreak ghcide and bump haskell-lsp version
Date: Wed, 11 Dec 2019 12:22:34 +0000
Message-ID: <75449.rc356567042@nixpkgs.nixlore.dev>
In-Reply-To: <75449.rc356361205@nixpkgs.nixlore.dev>
References: <75449@nixpkgs.nixlore.dev> <75449.rc356361205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75449#discussion_r356567042
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -865,8 +865,8 @@ default-package-overrides:
>    - haskell-gi-base ==0.23.0
>    - haskell-gi-overloading ==1.0
>    - haskell-lexer ==1.0.2
> -  - haskell-lsp ==0.15.0.0
> -  - haskell-lsp-types ==0.15.0.0
> +  - haskell-lsp ==0.17.0.0
> +  - haskell-lsp-types ==0.17.0.0

(This is known: https://github.com/digital-asset/ghcide/issues/219 It is fixed on `master`, but there has been no release since.)
