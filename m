From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Gambit and Gerbil
Date: Fri, 10 Aug 2018 18:06:19 +0000
Message-ID: <44847.c412161402@nixpkgs.nixlore.dev>
In-Reply-To: <44847@nixpkgs.nixlore.dev>
References: <44847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44847#issuecomment-412161402
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44847&attempt_id=f3769699-86f9-48bf-bf0a-882d4d0b5fdf)

Attempted: gambit-unstable, gerbil-unstable

Partial log (click to expand)
```
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
clang -O2 -Wno-deprecated-declarations -I"/usr/local/opt/openssl/include"   -Wno-unused -Wno-write-strings -Wdisabled-optimization -fwrapv -fno-strict-aliasing -fno-math-errno -fmodulo-sched -fomit-frame-pointer -fPIC -fno-common   -I"../include" -c -o "_t-univ-2.o" -I. -DHAVE_CONFIG_H _t-univ-2.c -D___LIBRARY
clang-5.0: warning: optimization flag '-fmodulo-sched' is not supported [-Wignored-optimization-argument]
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
clang -O2 -Wno-deprecated-declarations -I"/usr/local/opt/openssl/include"   -Wno-unused -Wno-write-strings -Wdisabled-optimization -fwrapv -fno-strict-aliasing -fno-math-errno -fmodulo-sched -fomit-frame-pointer -fPIC -fno-common   -I"../include" -c -o "_t-c-2.o" -I. -DHAVE_CONFIG_H _t-c-2.c -D___LIBRARY
clang-5.0: warning: optimization flag '-fmodulo-sched' is not supported [-Wignored-optimization-argument]
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
building of '/nix/store/1igkjj9g5l4xxwrivhqf51prs0bdkag3-gambit-unstable-2018-08-06.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/79xvdl57h4dfgr6xag2ysf6r6v9r83as-gerbil-unstable-2018-08-09.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1igkjj9g5l4xxwrivhqf51prs0bdkag3-gambit-unstable-2018-08-06.drv', '/nix/store/79xvdl57h4dfgr6xag2ysf6r6v9r83as-gerbil-unstable-2018-08-09.drv' failed
```
