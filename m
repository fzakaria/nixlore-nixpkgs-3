From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial WebAssembly/WASI cross-compilation support
Date: Wed, 17 Apr 2019 04:35:13 +0000
Message-ID: <56555.rc276076030@nixpkgs.nixlore.dev>
In-Reply-To: <56555.rc276075990@nixpkgs.nixlore.dev>
References: <56555@nixpkgs.nixlore.dev> <56555.rc276075990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56555#discussion_r276076030
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/8/compiler-rt.nix b/pkgs/development/compilers/llvm/8/compiler-rt.nix
> @@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
>      "-DCOMPILER_RT_BUILD_LIBFUZZER=OFF"

Although we'd need to make sure llvm cross still works in non-musl cases.
