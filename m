From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-file-transfer: 3.4 -> 3.5
Date: Wed, 12 Sep 2018 12:07:54 +0000
Message-ID: <46570.c420624326@nixpkgs.nixlore.dev>
In-Reply-To: <46570@nixpkgs.nixlore.dev>
References: <46570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46570#issuecomment-420624326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46570&attempt_id=f2a9e3af-5c90-4c2b-93e8-87ffa338b3bc)

Attempted: android-file-transfer

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/gsd5pkgglxmnzdqmmmrq9ahap72lh2lf-android-file-transfer-3.5
shrinking /nix/store/gsd5pkgglxmnzdqmmmrq9ahap72lh2lf-android-file-transfer-3.5/bin/android-file-transfer
shrinking /nix/store/gsd5pkgglxmnzdqmmmrq9ahap72lh2lf-android-file-transfer-3.5/bin/aft-mtp-mount
shrinking /nix/store/gsd5pkgglxmnzdqmmmrq9ahap72lh2lf-android-file-transfer-3.5/bin/aft-mtp-cli
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gsd5pkgglxmnzdqmmmrq9ahap72lh2lf-android-file-transfer-3.5/lib  /nix/store/gsd5pkgglxmnzdqmmmrq9ahap72lh2lf-android-file-transfer-3.5/bin
patching script interpreter paths in /nix/store/gsd5pkgglxmnzdqmmmrq9ahap72lh2lf-android-file-transfer-3.5
checking for references to /build in /nix/store/gsd5pkgglxmnzdqmmmrq9ahap72lh2lf-android-file-transfer-3.5...
postPatchMkspecs
/nix/store/gsd5pkgglxmnzdqmmmrq9ahap72lh2lf-android-file-transfer-3.5
```
