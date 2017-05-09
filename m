From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use consistent package naming for HEAD.nix files
Date: Tue, 09 May 2017 16:16:28 +0000
Message-ID: <25631.rc115533299@nixpkgs.nixlore.dev>
In-Reply-To: <25631.rc115514205@nixpkgs.nixlore.dev>
References: <25631@nixpkgs.nixlore.dev> <25631.rc115514205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25631#discussion_r115533299
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
> @@ -12,7 +12,7 @@ let
>  
>    commonBuildInputs = [ ghc perl autoconf automake happy alex python3 ];
>  
> -  version = "8.1.20170106";
> +  version = "2017-01-06";

noted: I will push the case specific to GHC and GHCjs in a new PR
