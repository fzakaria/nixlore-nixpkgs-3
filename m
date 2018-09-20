From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opusfile: 0.10 -> 0.11
Date: Thu, 20 Sep 2018 13:59:50 +0000
Message-ID: <46981.c423194035@nixpkgs.nixlore.dev>
In-Reply-To: <46981@nixpkgs.nixlore.dev>
References: <46981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46981#issuecomment-423194035
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46981&attempt_id=cbdfd548-be3b-4346-bdc4-ef0b63b5e861)

Attempted: opusfile

Partial log (click to expand)
```
make[1]: Leaving directory '/build/opusfile-0.11'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7g1hicyzx2s9b28qjsnzjc45j28dz73c-opusfile-0.11
shrinking /nix/store/7g1hicyzx2s9b28qjsnzjc45j28dz73c-opusfile-0.11/lib/libopusurl.so.0.4.4
shrinking /nix/store/7g1hicyzx2s9b28qjsnzjc45j28dz73c-opusfile-0.11/lib/libopusfile.so.0.4.4
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7g1hicyzx2s9b28qjsnzjc45j28dz73c-opusfile-0.11/lib
patching script interpreter paths in /nix/store/7g1hicyzx2s9b28qjsnzjc45j28dz73c-opusfile-0.11
checking for references to /build in /nix/store/7g1hicyzx2s9b28qjsnzjc45j28dz73c-opusfile-0.11...
/nix/store/7g1hicyzx2s9b28qjsnzjc45j28dz73c-opusfile-0.11
```
