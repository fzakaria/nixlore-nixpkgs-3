From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: 10.0.0 -> 10.0.1
Date: Sat, 23 May 2020 08:36:10 +0000
Message-ID: <88248.c633007696@nixpkgs.nixlore.dev>
In-Reply-To: <88248@nixpkgs.nixlore.dev>
References: <88248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88248#issuecomment-633007696
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is the result I get with `nixpkgs-review pr 88248` I only have 3 fails:
> 
> ```
> 4 packages failed to build:
> google-cloud-cpp python37Packages.tiledb python38Packages.tiledb scry
> 
> 25 packages built:
> ameba bat-extras.prettybat chromium clang-tools clang_10 crystal crystal2nix crystal_0_31 crystal_0_32 crystal_0_33 embree2 gitAndTools.thicket icr ispc lld_10 lldb_10 llvm_10 lucky-cli luxcorerender mint oq shards tiledb tinygo zig
> ```
> 
> on a x86_64 system.
> The `tiledb`-fails are because of tests, previously these had nothing to do wit the compiler.
> `google-cloud-cpp` fails on master also (with clang 10.0.0). and seems to be unrelated to llvm.

In doubt I would trust this result more. I don't have a nix-daemon running on this machine, so there might be subtle bugs.
