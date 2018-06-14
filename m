From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppcheck: 1.83 -> 1.84
Date: Thu, 14 Jun 2018 15:47:22 +0000
Message-ID: <42020.c397343438@nixpkgs.nixlore.dev>
In-Reply-To: <42020@nixpkgs.nixlore.dev>
References: <42020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42020#issuecomment-397343438
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42020&attempt_id=94e1127c-54bc-4afd-bd39-ccd0974e7f22)

Attempted: cppcheck

Partial log (click to expand)
```
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3jzknhpgy5x7db07mrr199zd3kn6c9x6-cppcheck-1.84/bin
patching script interpreter paths in /nix/store/3jzknhpgy5x7db07mrr199zd3kn6c9x6-cppcheck-1.84
checking for references to /build in /nix/store/3jzknhpgy5x7db07mrr199zd3kn6c9x6-cppcheck-1.84...
shrinking RPATHs of ELF executables and libraries in /nix/store/vf3ia7wk5myayhlzs4a84p1mrbmb4r24-cppcheck-1.84-man
gzipping man pages under /nix/store/vf3ia7wk5myayhlzs4a84p1mrbmb4r24-cppcheck-1.84-man/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vf3ia7wk5myayhlzs4a84p1mrbmb4r24-cppcheck-1.84-man
checking for references to /build in /nix/store/vf3ia7wk5myayhlzs4a84p1mrbmb4r24-cppcheck-1.84-man...
/nix/store/3jzknhpgy5x7db07mrr199zd3kn6c9x6-cppcheck-1.84
```
