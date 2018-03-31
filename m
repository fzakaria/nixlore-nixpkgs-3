From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closurecompiler: 20180204 -> 20180319
Date: Sat, 31 Mar 2018 19:07:05 +0000
Message-ID: <38244.c377715919@nixpkgs.nixlore.dev>
In-Reply-To: <38244@nixpkgs.nixlore.dev>
References: <38244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38244#issuecomment-377715919
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38244&attempt_id=24afed0b-e8a6-46ed-8710-9f0223a96d58)

Attempted: closurecompiler

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5cwv2kws2j74bchi3gd1fknaxglrplmi-closure-compiler-20180319
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5cwv2kws2j74bchi3gd1fknaxglrplmi-closure-compiler-20180319/bin
patching script interpreter paths in /nix/store/5cwv2kws2j74bchi3gd1fknaxglrplmi-closure-compiler-20180319
checking for references to /build in /nix/store/5cwv2kws2j74bchi3gd1fknaxglrplmi-closure-compiler-20180319...
/nix/store/5cwv2kws2j74bchi3gd1fknaxglrplmi-closure-compiler-20180319
```
