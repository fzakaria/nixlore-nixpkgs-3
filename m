From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: bump runtime LLVM to match upstream
Date: Wed, 23 Oct 2019 09:29:47 +0000
Message-ID: <71430.rc337942195@nixpkgs.nixlore.dev>
In-Reply-To: <71430.rc336993903@nixpkgs.nixlore.dev>
References: <71430@nixpkgs.nixlore.dev> <71430.rc336993903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71430#discussion_r337942195
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -1,6 +1,6 @@
>  { stdenv, removeReferencesTo, pkgsBuildBuild, pkgsBuildHost, pkgsBuildTarget
>  , fetchurl, file, python2
> -, llvm_7, darwin, git, cmake, rustPlatform
> +, llvm_9, darwin, git, cmake, rustPlatform

In that case please leave a note in rustc for maintainers to also check for the used llvm version when updating rustc.
