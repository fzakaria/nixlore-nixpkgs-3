From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotests: init at 1.5.2
Date: Sat, 17 Feb 2018 06:34:55 +0000
Message-ID: <33431.c366421344@nixpkgs.nixlore.dev>
In-Reply-To: <33431@nixpkgs.nixlore.dev>
References: <33431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33431#issuecomment-366421344
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33431&attempt_id=cfcaf5b9-bf86-45fb-ac6a-1c93e9867468)

Partial log (click to expand)
```
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/52ckf2p0xlpwh9g8f4yznyyzkmalxc9n-gotests-1.5.2-bin/bin
patching script interpreter paths in /nix/store/52ckf2p0xlpwh9g8f4yznyyzkmalxc9n-gotests-1.5.2-bin
checking for references to /build in /nix/store/52ckf2p0xlpwh9g8f4yznyyzkmalxc9n-gotests-1.5.2-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/00sp42xy91665dk4znhx9ybvss26x2bw-gotests-1.5.2
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/00sp42xy91665dk4znhx9ybvss26x2bw-gotests-1.5.2
checking for references to /build in /nix/store/00sp42xy91665dk4znhx9ybvss26x2bw-gotests-1.5.2...
/nix/store/52ckf2p0xlpwh9g8f4yznyyzkmalxc9n-gotests-1.5.2-bin
```
