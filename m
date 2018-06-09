From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.4.23 -> 0.4.24
Date: Sat, 09 Jun 2018 20:25:22 +0000
Message-ID: <41631.c395996272@nixpkgs.nixlore.dev>
In-Reply-To: <41631@nixpkgs.nixlore.dev>
References: <41631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41631#issuecomment-395996272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41631&attempt_id=08e878be-8e7f-4783-88df-ff5339bcd5b3)

Attempted: solc

Partial log (click to expand)
```
[ 99%] Building CXX object test/tools/CMakeFiles/solfuzzer.dir/fuzzer.cpp.o
[100%] Linking CXX executable solfuzzer
[100%] Built target solfuzzer
running tests
dyld: Library not loaded: libsolc.dylib
  Referenced from: /private/tmp/nix-build-solc-0.4.24.drv-0/source/build/./test/soltest
  Reason: image not found
/nix/store/3ydl37rpwsb0qm274b72qi5pq55v2bv9-stdenv-darwin/setup: line 1289: 95064 Abort trap: 6           LD_LIBRARY_PATH=./libsolc:./libsolidity:./liblll:./libevmasm:./libdevcore:$LD_LIBRARY_PATH ./test/soltest -p -- --no-ipc --no-smt --testpath ../test
builder for '/nix/store/v7l6a02d638bl2ci705f1nc7k6dgv6zv-solc-0.4.24.drv' failed with exit code 134
error: build of '/nix/store/v7l6a02d638bl2ci705f1nc7k6dgv6zv-solc-0.4.24.drv' failed
```
