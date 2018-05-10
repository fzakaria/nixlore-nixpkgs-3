From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix android prebuilt ghc [Fixes #40194]
Date: Thu, 10 May 2018 03:53:42 +0000
Message-ID: <40210.rc187233977@nixpkgs.nixlore.dev>
In-Reply-To: <40210.rc187110751@nixpkgs.nixlore.dev>
References: <40210@nixpkgs.nixlore.dev> <40210.rc187110751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40210#discussion_r187233977
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.4.2-hsc2hs-cross-build.patch b/pkgs/development/compilers/ghc/8.4.2-hsc2hs-cross-build.patch
> @@ -0,0 +1,41 @@
> +Submodule utils/hsc2hs 9483ad1006..738f3666c8:

Fixed, thanks
