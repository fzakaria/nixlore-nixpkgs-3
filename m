From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.21.0 -> 1.22.1
Date: Tue, 26 Dec 2017 19:53:18 +0000
Message-ID: <31982.r85585642@nixpkgs.nixlore.dev>
In-Reply-To: <31982@nixpkgs.nixlore.dev>
References: <31982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31982#pullrequestreview-85585642
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
Assembling stage1 compiler (aarch64-unknown-linux-gnu)
Building stage1 std artifacts (aarch64-unknown-linux-gnu -> aarch64-unknown-linux-gnu)
   Compiling cc v1.0.0
   Compiling unwind v0.0.0 (file:///build/rustc-1.22.1-src/src/libunwind)
   Compiling libc v0.2.31
   Compiling core v0.0.0 (file:///build/rustc-1.22.1-src/src/libcore)
   Compiling filetime v0.1.12
   Compiling build_helper v0.1.0 (file:///build/rustc-1.22.1-src/src/build_helper)
building of '/nix/store/zv3divslir38fikscza7x60lbp3fldm4-rustc-1.22.1.drv' timed out after 3600 seconds
error: build of '/nix/store/zv3divslir38fikscza7x60lbp3fldm4-rustc-1.22.1.drv' failed
```
