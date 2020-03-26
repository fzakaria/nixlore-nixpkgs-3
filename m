From: "mikesperber" <mikesperber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polysemy-plugin: fix build
Date: Thu, 26 Mar 2020 12:23:15 +0000
Message-ID: <83294.rc398529723@nixpkgs.nixlore.dev>
In-Reply-To: <83294.rc398451467@nixpkgs.nixlore.dev>
References: <83294@nixpkgs.nixlore.dev> <83294.rc398451467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83294#discussion_r398529723
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -846,6 +846,7 @@ default-package-overrides:
>    - ghc-source-gen ==0.3.0.0
>    - ghc-syntax-highlighter ==0.0.5.0
>    - ghc-tcplugins-extra ==0.4
> +  - ghc-tcplugins-extra ==0.3.2

Done. (Was already rebased.)
