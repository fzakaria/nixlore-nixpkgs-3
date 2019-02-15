From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow using LLVM for cross compilation toolchain
Date: Fri, 15 Feb 2019 23:54:01 +0000
Message-ID: <55750.rc257427938@nixpkgs.nixlore.dev>
In-Reply-To: <55750.rc256896726@nixpkgs.nixlore.dev>
References: <55750@nixpkgs.nixlore.dev> <55750.rc256896726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55750#discussion_r257427938
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/5/clang/default.nix b/pkgs/development/compilers/llvm/5/clang/default.nix
> @@ -4,7 +4,6 @@
>  }:
>  
>  let
> -  gcc = if stdenv.cc.isGNU then stdenv.cc.cc else stdenv.cc.cc.gcc;

Yes @dtzWill beat me to linking https://reviews.llvm.org/D28791
