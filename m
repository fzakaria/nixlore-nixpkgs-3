From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fldigi: 4.0.16 -> 4.0.17
Date: Tue, 19 Jun 2018 20:09:05 +0000
Message-ID: <42267.c398528612@nixpkgs.nixlore.dev>
In-Reply-To: <42267@nixpkgs.nixlore.dev>
References: <42267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42267#issuecomment-398528612
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42267&attempt_id=2bb31fa4-add8-44d5-b454-eaeb9a19f62b)

Attempted: fldigi

Partial log (click to expand)
```
make[1]: Leaving directory '/build/fldigi-4.0.17'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/87mml563vxqamznb9i9kfyi1pz9ldkxj-fldigi-4.0.17
shrinking /nix/store/87mml563vxqamznb9i9kfyi1pz9ldkxj-fldigi-4.0.17/bin/fldigi
shrinking /nix/store/87mml563vxqamznb9i9kfyi1pz9ldkxj-fldigi-4.0.17/bin/flarq
gzipping man pages under /nix/store/87mml563vxqamznb9i9kfyi1pz9ldkxj-fldigi-4.0.17/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/87mml563vxqamznb9i9kfyi1pz9ldkxj-fldigi-4.0.17/bin
patching script interpreter paths in /nix/store/87mml563vxqamznb9i9kfyi1pz9ldkxj-fldigi-4.0.17
checking for references to /build in /nix/store/87mml563vxqamznb9i9kfyi1pz9ldkxj-fldigi-4.0.17...
```
