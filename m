From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Haskell multiple outputs: bin etc lib (take three)
Date: Thu, 14 Dec 2017 11:35:17 +0000
Message-ID: <32629.rc156920476@nixpkgs.nixlore.dev>
In-Reply-To: <32629.r83474834@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev> <32629.r83474834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629#discussion_r156920476
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.2.1.nix b/pkgs/development/compilers/ghc/8.2.1.nix
> @@ -10,7 +10,7 @@
>  let
>    inherit (bootPkgs) ghc;
>    version = "8.2.1";
> -
> +  preReleaseName = "ghc-8.2.1";

What is this for?
