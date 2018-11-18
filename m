From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] synthv1: 0.9.2 -> 0.9.3
Date: Sun, 18 Nov 2018 08:02:38 +0000
Message-ID: <50553.c439674805@nixpkgs.nixlore.dev>
In-Reply-To: <50553@nixpkgs.nixlore.dev>
References: <50553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50553#issuecomment-439674805
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50553&attempt_id=b3842036-cac7-4816-9084-191ad5e06d90)

Attempted: synthv1

Partial log (click to expand)
```
shrinking /nix/store/nh35whbv7xj7v0a2qxhpqwd0i6pqzkj1-synthv1-0.9.3/lib/lv2/synthv1.lv2/synthv1_ui.so
shrinking /nix/store/nh35whbv7xj7v0a2qxhpqwd0i6pqzkj1-synthv1-0.9.3/bin/synthv1_jack
gzipping man pages under /nix/store/nh35whbv7xj7v0a2qxhpqwd0i6pqzkj1-synthv1-0.9.3/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nh35whbv7xj7v0a2qxhpqwd0i6pqzkj1-synthv1-0.9.3/lib  /nix/store/nh35whbv7xj7v0a2qxhpqwd0i6pqzkj1-synthv1-0.9.3/bin
patching script interpreter paths in /nix/store/nh35whbv7xj7v0a2qxhpqwd0i6pqzkj1-synthv1-0.9.3
checking for references to /build in /nix/store/nh35whbv7xj7v0a2qxhpqwd0i6pqzkj1-synthv1-0.9.3...
postPatchMkspecs
postPatchMkspecs
/nix/store/nh35whbv7xj7v0a2qxhpqwd0i6pqzkj1-synthv1-0.9.3
```
