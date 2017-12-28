From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: wire up new binary ghc for bootstrapping
Date: Thu, 28 Dec 2017 14:21:52 +0000
Message-ID: <33129.rc158949594@nixpkgs.nixlore.dev>
In-Reply-To: <33129.patch.695a026f5fb5@nixpkgs.nixlore.dev>
References: <33129@nixpkgs.nixlore.dev> <33129.patch.695a026f5fb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33129#discussion_r158949594
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -6,6 +6,9 @@ let
>      "ghc6102Binary"
>      "ghc704Binary"
>      "ghc742Binary"
> +    "ghc784Binary"

This mean we can get rid of those ignored integer simple flags?
