From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fldigi: 4.0.16 -> 4.0.17
Date: Tue, 19 Jun 2018 20:26:47 +0000
Message-ID: <42267.c398533912@nixpkgs.nixlore.dev>
In-Reply-To: <42267@nixpkgs.nixlore.dev>
References: <42267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42267#issuecomment-398533912
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42267&attempt_id=689344a3-b200-4549-8860-ac9ae3736599)

Attempted: fldigi

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vcbwg7id1sqhvhv6l398j7qwh0879qmp-fldigi-4.0.17
shrinking /nix/store/vcbwg7id1sqhvhv6l398j7qwh0879qmp-fldigi-4.0.17/bin/flarq
shrinking /nix/store/vcbwg7id1sqhvhv6l398j7qwh0879qmp-fldigi-4.0.17/bin/fldigi
gzipping man pages under /nix/store/vcbwg7id1sqhvhv6l398j7qwh0879qmp-fldigi-4.0.17/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vcbwg7id1sqhvhv6l398j7qwh0879qmp-fldigi-4.0.17/bin
patching script interpreter paths in /nix/store/vcbwg7id1sqhvhv6l398j7qwh0879qmp-fldigi-4.0.17
checking for references to /build in /nix/store/vcbwg7id1sqhvhv6l398j7qwh0879qmp-fldigi-4.0.17...
/nix/store/vcbwg7id1sqhvhv6l398j7qwh0879qmp-fldigi-4.0.17
```
