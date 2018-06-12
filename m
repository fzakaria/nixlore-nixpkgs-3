From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: 1.1.5 -> 1.1.6
Date: Tue, 12 Jun 2018 12:49:47 +0000
Message-ID: <41845.c396577489@nixpkgs.nixlore.dev>
In-Reply-To: <41845@nixpkgs.nixlore.dev>
References: <41845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41845#issuecomment-396577489
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41845&attempt_id=bfd15b4f-6955-4aa2-9ca4-cea5ef27e373)

Attempted: borgbackup

Partial log (click to expand)
```
building 'borg.platform.darwin' extension
clang -Wno-unused-result -Wsign-compare -Wunreachable-code -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -I/nix/store/l1xvmpqqb3mchsjnjki18siij7yw2w2s-python3-3.6.5/include/python3.6m -c src/borg/platform/darwin.c -o build/temp.macosx-10.6-x86_64-3.6/src/borg/platform/darwin.o
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
clang -bundle -undefined dynamic_lookup build/temp.macosx-10.6-x86_64-3.6/src/borg/platform/darwin.o -L/nix/store/l1xvmpqqb3mchsjnjki18siij7yw2w2s-python3-3.6.5/lib -o /private/tmp/nix-build-borgbackup-1.1.6.drv-0/borgbackup-1.1.6/src/borg/platform/darwin.cpython-36m-darwin.so

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/mlrzvcphgzfv92g9ngdirpsm21iard32-borgbackup-1.1.6
```
