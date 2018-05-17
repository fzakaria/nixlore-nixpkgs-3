From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] ghc, haskell-infra: Improve cross-compilation
Date: Thu, 17 May 2018 23:43:19 +0000
Message-ID: <40642.rc189131441@nixpkgs.nixlore.dev>
In-Reply-To: <40642.patch.4b480942851d@nixpkgs.nixlore.dev>
References: <40642@nixpkgs.nixlore.dev> <40642.patch.4b480942851d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40642#discussion_r189131441
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.4.2.nix b/pkgs/development/compilers/ghc/8.4.2.nix
> @@ -24,7 +24,15 @@
>    # platform). Static libs are always built.
>    enableShared ? !targetPlatform.useAndroidPrebuilt

You wish to allow dynamic linking here but not 8.2?
