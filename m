From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libmpack: fix darwin build
Date: Thu, 16 Nov 2017 22:06:09 +0000
Message-ID: <31759.r77279591@nixpkgs.nixlore.dev>
In-Reply-To: <31759@nixpkgs.nixlore.dev>
References: <31759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31759#pullrequestreview-77279591
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
      _lmpack_unpacker_new in lmpack-2d54d3.o
      _lmpack_packer_new in lmpack-2d54d3.o
      _lmpack_session_new in lmpack-2d54d3.o
      ...
ld: symbol(s) not found for architecture x86_64
clang-4.0: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:117: mpack.so] Error 1
error: build of '/nix/store/yas2ybwc4d6k7dqqlyw12za2mzaxqj5z-lua5.2-lua-mpack-1.0.7_ef025224a799066b818120fb1f30a308543a6e99.drv' failed on ‘mac1’
builder for '/nix/store/yas2ybwc4d6k7dqqlyw12za2mzaxqj5z-lua5.2-lua-mpack-1.0.7_ef025224a799066b818120fb1f30a308543a6e99.drv' failed with exit code 2
error: build of ‘/nix/store/yas2ybwc4d6k7dqqlyw12za2mzaxqj5z-lua5.2-lua-mpack-1.0.7_ef025224a799066b818120fb1f30a308543a6e99.drv’ failed
```
