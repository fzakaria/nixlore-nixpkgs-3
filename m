From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_4: fix cosmetic issue in help output
Date: Mon, 26 Feb 2018 15:05:00 +0000
Message-ID: <35674.c368532329@nixpkgs.nixlore.dev>
In-Reply-To: <35674@nixpkgs.nixlore.dev>
References: <35674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35674#issuecomment-368532329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35674&attempt_id=8a248e3f-f7bc-4ea2-bdab-41255ec80efc)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/wwac3fvfnkmzdvhikgmsr9zp358vl8ad-llvm-4.0.1/lib  /nix/store/wwac3fvfnkmzdvhikgmsr9zp358vl8ad-llvm-4.0.1/bin
patching script interpreter paths in /nix/store/wwac3fvfnkmzdvhikgmsr9zp358vl8ad-llvm-4.0.1
checking for references to /build in /nix/store/wwac3fvfnkmzdvhikgmsr9zp358vl8ad-llvm-4.0.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/9v0azx9fhnix5s08phn0j7cxxxl8fc43-llvm-4.0.1-lib
shrinking /nix/store/9v0azx9fhnix5s08phn0j7cxxxl8fc43-llvm-4.0.1-lib/lib/libLLVM-4.0.so
strip is /nix/store/ggjc1mfsicyq31xlg5d51hl9lc21wxnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9v0azx9fhnix5s08phn0j7cxxxl8fc43-llvm-4.0.1-lib/lib
patching script interpreter paths in /nix/store/9v0azx9fhnix5s08phn0j7cxxxl8fc43-llvm-4.0.1-lib
checking for references to /build in /nix/store/9v0azx9fhnix5s08phn0j7cxxxl8fc43-llvm-4.0.1-lib...
/nix/store/wwac3fvfnkmzdvhikgmsr9zp358vl8ad-llvm-4.0.1
```
