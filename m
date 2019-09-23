From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm and clang conflict
Date: Mon, 23 Sep 2019 00:28:46 +0000
Message-ID: <3530.c533932808@nixpkgs.nixlore.dev>
In-Reply-To: <3530@nixpkgs.nixlore.dev>
References: <3530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3530#issuecomment-533932808
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be fixed:

```
warning: there are multiple derivations named 'llvm-8.0.1'; using the first one
warning: there are multiple derivations named 'clang-7.1.0'; using the first one
installing 'llvm-8.0.1'
installing 'clang-7.1.0'
these paths will be fetched (127.23 MiB download, 630.13 MiB unpacked):
  /nix/store/2xrspa4s53dil43nfwixrx2k2xfjzd17-clang-7.1.0-python
  /nix/store/54bn99pcf7smzzw95a2mxgaxf1bz1g83-llvm-8.0.1-python
  /nix/store/782wdzc1r9m5asmlz0983sm8s68lkxfl-clang-7.1.0-lib
  /nix/store/di3k5bxzaqcn8mvcv0dsgqskapk5yjyb-clang-7.1.0
  /nix/store/qz4s1lnaz4p2ywwnhd36s6pbpy0qqczx-llvm-7.1.0-lib
  /nix/store/z62gw313nyslapbw3mhrlsxm18hb7a41-llvm-8.0.1
copying path '/nix/store/2xrspa4s53dil43nfwixrx2k2xfjzd17-clang-7.1.0-python' from 'https://cache.nixos.org'...
copying path '/nix/store/54bn99pcf7smzzw95a2mxgaxf1bz1g83-llvm-8.0.1-python' from 'https://cache.nixos.org'...
copying path '/nix/store/z62gw313nyslapbw3mhrlsxm18hb7a41-llvm-8.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/qz4s1lnaz4p2ywwnhd36s6pbpy0qqczx-llvm-7.1.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/782wdzc1r9m5asmlz0983sm8s68lkxfl-clang-7.1.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/di3k5bxzaqcn8mvcv0dsgqskapk5yjyb-clang-7.1.0' from 'https://cache.nixos.org'...
building '/nix/store/qlj3921mbkr2rcb9dirjadsx6p8h728l-user-environment.drv'...
created 492 symlinks in user environment
```
