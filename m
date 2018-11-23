From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enable musl support for ebtables
Date: Fri, 23 Nov 2018 10:11:44 +0000
Message-ID: <50242.c441200697@nixpkgs.nixlore.dev>
In-Reply-To: <50242@nixpkgs.nixlore.dev>
References: <50242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50242#issuecomment-441200697
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50242&attempt_id=7790b773-4b8d-40dd-a78a-86022c8cfb69)

Attempted: pkgsCross.aarch64-multiplatform.ebtables

Partial log (click to expand)
```
shrinking /nix/store/s4qr6dybldmmdagjygkpxcw6is43r0sg-ebtables-2.0.10-4-aarch64-unknown-linux-gnu/lib/libebt_vlan.so
shrinking /nix/store/s4qr6dybldmmdagjygkpxcw6is43r0sg-ebtables-2.0.10-4-aarch64-unknown-linux-gnu/sbin/ebtables-restore
shrinking /nix/store/s4qr6dybldmmdagjygkpxcw6is43r0sg-ebtables-2.0.10-4-aarch64-unknown-linux-gnu/sbin/ebtables
gzipping man pages under /nix/store/s4qr6dybldmmdagjygkpxcw6is43r0sg-ebtables-2.0.10-4-aarch64-unknown-linux-gnu/share/man/
aarch64-unknown-linux-gnu-strip is /nix/store/spkgb1j8yhnj1k6hqvqd4plbh7p39a1a-aarch64-unknown-linux-gnu-binutils-2.30/bin/aarch64-unknown-linux-gnu-strip
stripping (with command aarch64-unknown-linux-gnu-strip and flags -S) in /nix/store/s4qr6dybldmmdagjygkpxcw6is43r0sg-ebtables-2.0.10-4-aarch64-unknown-linux-gnu/lib  /nix/store/s4qr6dybldmmdagjygkpxcw6is43r0sg-ebtables-2.0.10-4-aarch64-unknown-linux-gnu/sbin
patching script interpreter paths in /nix/store/s4qr6dybldmmdagjygkpxcw6is43r0sg-ebtables-2.0.10-4-aarch64-unknown-linux-gnu
checking for references to /build in /nix/store/s4qr6dybldmmdagjygkpxcw6is43r0sg-ebtables-2.0.10-4-aarch64-unknown-linux-gnu...
moving /nix/store/s4qr6dybldmmdagjygkpxcw6is43r0sg-ebtables-2.0.10-4-aarch64-unknown-linux-gnu/sbin/* to /nix/store/s4qr6dybldmmdagjygkpxcw6is43r0sg-ebtables-2.0.10-4-aarch64-unknown-linux-gnu/bin
/nix/store/s4qr6dybldmmdagjygkpxcw6is43r0sg-ebtables-2.0.10-4-aarch64-unknown-linux-gnu
```
