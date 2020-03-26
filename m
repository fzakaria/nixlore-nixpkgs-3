From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polysemy-plugin: fix build
Date: Thu, 26 Mar 2020 10:06:23 +0000
Message-ID: <83294.rc398451467@nixpkgs.nixlore.dev>
In-Reply-To: <83294.patch.3fe55e10b394@nixpkgs.nixlore.dev>
References: <83294@nixpkgs.nixlore.dev> <83294.patch.3fe55e10b394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83294#discussion_r398451467
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -846,6 +846,7 @@ default-package-overrides:
>    - ghc-source-gen ==0.3.0.0
>    - ghc-syntax-highlighter ==0.0.5.0
>    - ghc-tcplugins-extra ==0.4
> +  - ghc-tcplugins-extra ==0.3.2

This should actually go in this list:

https://github.com/NixOS/nixpkgs/blob/89bcf4b7e23f52af03acd81f70cd13deb9b033fd/pkgs/development/haskell-modules/configuration-hackage2nix.yaml#L2356

Also, please rebase this on top of `haskell-updates`.
