From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darcs: unpin ghc (use 8.4.x) version
Date: Sat, 15 Sep 2018 18:00:01 +0000
Message-ID: <46707.c421608296@nixpkgs.nixlore.dev>
In-Reply-To: <46707@nixpkgs.nixlore.dev>
References: <46707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46707#issuecomment-421608296
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46707&attempt_id=edbc9318-7734-4dc5-ac6f-dffb7df6c38f)

Attempted: darcs

Partial log (click to expand)
```
[19 of 19] Compiling Main             ( tests/Main.hs, dist/build/graphviz-testsuite/graphviz-testsuite-tmp/Main.o )
Linking dist/build/graphviz-testsuite/graphviz-testsuite ...
clang-5.0: warning: argument unused during compilation: '-nopie' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-nopie' [-Wunused-command-line-argument]
running tests
Running 1 test suites...
Test suite graphviz-testsuite: RUNNING...
building of '/nix/store/4j2ijzjylyjaggqy0i1sxqpz5prb76h4-graphviz-2999.20.0.2.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/bjqb35rrgjzxj6b8v0did362ck8qai1j-darcs-2.14.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bjqb35rrgjzxj6b8v0did362ck8qai1j-darcs-2.14.1.drv' failed
```
