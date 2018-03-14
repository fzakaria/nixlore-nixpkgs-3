From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notary: 0.5.1 -> 0.6.0
Date: Wed, 14 Mar 2018 08:54:26 +0000
Message-ID: <36804.c372947586@nixpkgs.nixlore.dev>
In-Reply-To: <36804@nixpkgs.nixlore.dev>
References: <36804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36804#issuecomment-372947586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36804&attempt_id=ab1faab3-1ca5-4628-9417-7665935fb5d9)

Attempted: notary

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9p5s9iy6azvfqs8w584l0b3916ivpcfl-notary-0.6.0-bin
shrinking /nix/store/9p5s9iy6azvfqs8w584l0b3916ivpcfl-notary-0.6.0-bin/bin/notary
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9p5s9iy6azvfqs8w584l0b3916ivpcfl-notary-0.6.0-bin/bin
patching script interpreter paths in /nix/store/9p5s9iy6azvfqs8w584l0b3916ivpcfl-notary-0.6.0-bin
checking for references to /build in /nix/store/9p5s9iy6azvfqs8w584l0b3916ivpcfl-notary-0.6.0-bin...
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
/nix/store/9p5s9iy6azvfqs8w584l0b3916ivpcfl-notary-0.6.0-bin
```
