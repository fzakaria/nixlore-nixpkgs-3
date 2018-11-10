From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.18 -> 1.18.1
Date: Sat, 10 Nov 2018 05:16:46 +0000
Message-ID: <50124.c437559350@nixpkgs.nixlore.dev>
In-Reply-To: <50124@nixpkgs.nixlore.dev>
References: <50124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50124#issuecomment-437559350
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50124&attempt_id=d4cd91ca-a4ff-40cf-92c5-fc5bae652856)

Attempted: gdbm

Partial log (click to expand)
```
shrinking /nix/store/bnc5hq9bhi4mgfzcm5scgqw5g27zrisi-gdbm-1.18.1/bin/gdbm_load
shrinking /nix/store/bnc5hq9bhi4mgfzcm5scgqw5g27zrisi-gdbm-1.18.1/bin/gdbmtool
shrinking /nix/store/bnc5hq9bhi4mgfzcm5scgqw5g27zrisi-gdbm-1.18.1/lib/libgdbm_compat.so.4.0.0
shrinking /nix/store/bnc5hq9bhi4mgfzcm5scgqw5g27zrisi-gdbm-1.18.1/lib/libgdbm.so.6.0.0
gzipping man pages under /nix/store/bnc5hq9bhi4mgfzcm5scgqw5g27zrisi-gdbm-1.18.1/share/man/
strip is /nix/store/426i2d272x6c8j4shwl1377xj2cf1ijj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bnc5hq9bhi4mgfzcm5scgqw5g27zrisi-gdbm-1.18.1/lib  /nix/store/bnc5hq9bhi4mgfzcm5scgqw5g27zrisi-gdbm-1.18.1/bin
patching script interpreter paths in /nix/store/bnc5hq9bhi4mgfzcm5scgqw5g27zrisi-gdbm-1.18.1
checking for references to /build in /nix/store/bnc5hq9bhi4mgfzcm5scgqw5g27zrisi-gdbm-1.18.1...
/nix/store/bnc5hq9bhi4mgfzcm5scgqw5g27zrisi-gdbm-1.18.1
```
