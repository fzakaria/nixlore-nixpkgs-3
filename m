From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Monthly update for Gambit and Gerbil
Date: Wed, 04 Apr 2018 12:38:57 +0000
Message-ID: <38365.c378585256@nixpkgs.nixlore.dev>
In-Reply-To: <38365@nixpkgs.nixlore.dev>
References: <38365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38365#issuecomment-378585256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38365&attempt_id=2ffd1757-25e6-4851-83a4-4e26470a2abf)

Attempted: gambit, gambit-unstable, gerbil-unstable

The following builds were skipped because they don't evaluate on x86_64-darwin: garbil

Partial log (click to expand)
```
clang -Wno-deprecated-declarations -I"/usr/local/opt/openssl/include"   -Wno-unused -Wno-write-strings -Wdisabled-optimization -O2 -fwrapv -fno-strict-aliasing -fno-math-errno -fmodulo-sched -fomit-frame-pointer -fPIC -fno-common   -I"../include" -c -o "_t-univ-4.o" -I. -DHAVE_CONFIG_H _t-univ-4.c -D___LIBRARY
clang-5.0: warning: optimization flag '-fmodulo-sched' is not supported [-Wignored-optimization-argument]
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
clang -Wno-deprecated-declarations -I"/usr/local/opt/openssl/include"   -Wno-unused -Wno-write-strings -Wdisabled-optimization -O2 -fwrapv -fno-strict-aliasing -fno-math-errno -fmodulo-sched -fomit-frame-pointer -fPIC -fno-common   -I"../include" -c -o "_t-univ-4.o" -I. -DHAVE_CONFIG_H _t-univ-4.c -D___LIBRARY
clang-5.0: warning: optimization flag '-fmodulo-sched' is not supported [-Wignored-optimization-argument]
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
building of '/nix/store/p4vhkvxvh95c3nhr25258cd14vc0bdby-gambit-4.8.9.drv' timed out after 1800 seconds
building of '/nix/store/9khgd0nzpc9y3h798gkakvrh1fcqfkbl-gambit-unstable-2018-03-26.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/gxakc16fjbz7pifnhqykc54f80aa2rah-gerbil-unstable-2018-04-03.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/9khgd0nzpc9y3h798gkakvrh1fcqfkbl-gambit-unstable-2018-03-26.drv', '/nix/store/gxakc16fjbz7pifnhqykc54f80aa2rah-gerbil-unstable-2018-04-03.drv', '/nix/store/p4vhkvxvh95c3nhr25258cd14vc0bdby-gambit-4.8.9.drv' failed
```
