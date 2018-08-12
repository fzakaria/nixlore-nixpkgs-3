From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: 1.1.6 -> 1.1.7
Date: Sun, 12 Aug 2018 11:15:37 +0000
Message-ID: <44933.c412335733@nixpkgs.nixlore.dev>
In-Reply-To: <44933@nixpkgs.nixlore.dev>
References: <44933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44933#issuecomment-412335733
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44933&attempt_id=7586712a-41c1-49cc-95e7-dced5b8820c0)

Attempted: borgbackup

Partial log (click to expand)
```
building 'borg.platform.darwin' extension
clang -Wno-unused-result -Wsign-compare -Wunreachable-code -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/v02kjyb7x10f6afynvmzd5sa1rhfnp4f-python3-3.6.6/include/python3.6m -c src/borg/platform/darwin.c -o build/temp.macosx-10.6-x86_64-3.6/src/borg/platform/darwin.o
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
clang -bundle -undefined dynamic_lookup build/temp.macosx-10.6-x86_64-3.6/src/borg/platform/darwin.o -L/nix/store/v02kjyb7x10f6afynvmzd5sa1rhfnp4f-python3-3.6.6/lib -o /private/tmp/nix-build-borgbackup-1.1.7.drv-0/borgbackup-1.1.7/src/borg/platform/darwin.cpython-36m-darwin.so

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/40l47p0szcl8fgkl96gy66hap79mc3nh-borgbackup-1.1.7
```
