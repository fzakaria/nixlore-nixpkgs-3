From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [wip] haskell: add core libraries logic to remove need for global package db
Date: Tue, 31 Jul 2018 14:30:32 +0000
Message-ID: <43300.rc206551309@nixpkgs.nixlore.dev>
In-Reply-To: <43300.patch.413455702590@nixpkgs.nixlore.dev>
References: <43300@nixpkgs.nixlore.dev> <43300.patch.413455702590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43300#discussion_r206551309
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.6.1.nix b/pkgs/development/compilers/ghc/8.6.1.nix
> @@ -208,6 +208,45 @@ stdenv.mkDerivation (rec {
>  
>      # Our Cabal compiler name
>      haskellCompilerName = "ghc-8.4.3";

Unrelated issue here, btw
