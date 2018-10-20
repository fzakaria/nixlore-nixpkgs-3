From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pokerth: 1.1.1 -> 1.1.2, refactor, Qt 5
Date: Sat, 20 Oct 2018 08:34:04 +0000
Message-ID: <46920.c431560977@nixpkgs.nixlore.dev>
In-Reply-To: <46920@nixpkgs.nixlore.dev>
References: <46920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46920#issuecomment-431560977
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46920&attempt_id=47f34df2-50e3-40fc-bbe6-7c7b4bd565a9)

Attempted: pokerth, pokerth-server

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/1abva9afdl4p1xrkhcsyr7pjsjzp38b7-pokerth-client-1.1.2
shrinking /nix/store/1abva9afdl4p1xrkhcsyr7pjsjzp38b7-pokerth-client-1.1.2/bin/pokerth
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1abva9afdl4p1xrkhcsyr7pjsjzp38b7-pokerth-client-1.1.2/bin
patching script interpreter paths in /nix/store/1abva9afdl4p1xrkhcsyr7pjsjzp38b7-pokerth-client-1.1.2
checking for references to /build in /nix/store/1abva9afdl4p1xrkhcsyr7pjsjzp38b7-pokerth-client-1.1.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/1abva9afdl4p1xrkhcsyr7pjsjzp38b7-pokerth-client-1.1.2
/nix/store/5vqcvjqyypr4935vq4xh0l47b24z2lhp-pokerth-server-1.1.2
```
