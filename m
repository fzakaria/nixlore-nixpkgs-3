From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix android prebuilt ghc [Fixes #40194]
Date: Wed, 09 May 2018 21:38:16 +0000
Message-ID: <40210.rc187183948@nixpkgs.nixlore.dev>
In-Reply-To: <40210.rc187110751@nixpkgs.nixlore.dev>
References: <40210@nixpkgs.nixlore.dev> <40210.rc187110751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40210#discussion_r187183948
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.4.2-hsc2hs-cross-build.patch b/pkgs/development/compilers/ghc/8.4.2-hsc2hs-cross-build.patch
> @@ -0,0 +1,41 @@
> +Submodule utils/hsc2hs 9483ad1006..738f3666c8:

https://github.com/haskell/hsc2hs/commit/738f3666c878ee9e79c3d5e819ef8b3460288edf.diff there is a `fetchPath` argument to prefix all paths in the patch so that it works.
