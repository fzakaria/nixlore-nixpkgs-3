From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use LLVM 6 with llvm-hs, don't run tests on Darwin.
Date: Sun, 05 Aug 2018 14:19:10 +0000
Message-ID: <44468.c410523286@nixpkgs.nixlore.dev>
In-Reply-To: <44468@nixpkgs.nixlore.dev>
References: <44468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44468#issuecomment-410523286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44468&attempt_id=00c9e70b-1ce0-4adf-8522-bf6231ccded1)

Attempted: haskellPackages.llvm-hs

Partial log (click to expand)
```
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5zdkwbayrnp85cnif9cpya92yzh65ilv-llvm-hs-6.3.0/lib
patching script interpreter paths in /nix/store/5zdkwbayrnp85cnif9cpya92yzh65ilv-llvm-hs-6.3.0
checking for references to /build in /nix/store/5zdkwbayrnp85cnif9cpya92yzh65ilv-llvm-hs-6.3.0...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/wxr8r9rkwd6jdzccpxxgjdpnq2a27ppl-llvm-hs-6.3.0-doc
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/wxr8r9rkwd6jdzccpxxgjdpnq2a27ppl-llvm-hs-6.3.0-doc
checking for references to /build in /nix/store/wxr8r9rkwd6jdzccpxxgjdpnq2a27ppl-llvm-hs-6.3.0-doc...
/nix/store/5zdkwbayrnp85cnif9cpya92yzh65ilv-llvm-hs-6.3.0
```
