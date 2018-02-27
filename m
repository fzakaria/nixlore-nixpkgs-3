From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.14 -> 1.14.1
Date: Tue, 27 Feb 2018 10:50:11 +0000
Message-ID: <35705.c368829403@nixpkgs.nixlore.dev>
In-Reply-To: <35705@nixpkgs.nixlore.dev>
References: <35705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35705#issuecomment-368829403
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35705&attempt_id=80387240-9418-4c16-bb9e-cc34f8b8f3d9)

Partial log (click to expand)
```
cannot build derivation '/nix/store/qx00wfik22433b4x41jv5s1bdnq9i7a8-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/5f4l9v2rvh5shrxaidcnv3wi0dpvq71h-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/xhp7xyn6rf0kch2yjqwarr5jmrwwak95-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/6995wb70qvlb7m8vsvi2xvp7m1bsryfy-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/fi2rr4mipn4jbwkfvl5v5jdxj5n08mc0-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/q9g8y0bqpb090ycgj9y0spis4hilf84n-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/dr2iarwb0wzlpnfvxikwzsb8zz1p36zk-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/w9vsk7n0icrgc9mha3yq3ljisyfg444f-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/n8m3krdlgzrq7kfny5cxld26wv3fpzf2-gdbm-1.14.1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/n8m3krdlgzrq7kfny5cxld26wv3fpzf2-gdbm-1.14.1.drv' failed
```
