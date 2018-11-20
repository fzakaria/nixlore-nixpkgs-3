From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtf: init at 0.4.0
Date: Tue, 20 Nov 2018 22:30:01 +0000
Message-ID: <50860.c440452506@nixpkgs.nixlore.dev>
In-Reply-To: <50860@nixpkgs.nixlore.dev>
References: <50860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50860#issuecomment-440452506
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50860&attempt_id=44004519-7d6d-47dd-9007-abd1d9b5f571)

Attempted: wtf

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p916cyb0i9b6hp786yz6aw23200866y7-wtf-0.4.0-bin
shrinking /nix/store/p916cyb0i9b6hp786yz6aw23200866y7-wtf-0.4.0-bin/bin/wtf
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p916cyb0i9b6hp786yz6aw23200866y7-wtf-0.4.0-bin/bin
patching script interpreter paths in /nix/store/p916cyb0i9b6hp786yz6aw23200866y7-wtf-0.4.0-bin
checking for references to /build in /nix/store/p916cyb0i9b6hp786yz6aw23200866y7-wtf-0.4.0-bin...
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
/nix/store/p916cyb0i9b6hp786yz6aw23200866y7-wtf-0.4.0-bin
```
