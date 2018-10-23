From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shairport-sync: 3.2.1 -> 3.2.2
Date: Tue, 23 Oct 2018 18:10:53 +0000
Message-ID: <48904.c432358755@nixpkgs.nixlore.dev>
In-Reply-To: <48904@nixpkgs.nixlore.dev>
References: <48904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48904#issuecomment-432358755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48904&attempt_id=2b9866b5-6341-4410-9ec9-9e6f65d9c1e9)

Attempted: shairport-sync

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/irj6wwl64j4bxv0x4339n2dlck3rlg0z-shairport-sync-3.2.2
shrinking /nix/store/irj6wwl64j4bxv0x4339n2dlck3rlg0z-shairport-sync-3.2.2/bin/shairport-sync
gzipping man pages under /nix/store/irj6wwl64j4bxv0x4339n2dlck3rlg0z-shairport-sync-3.2.2/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/irj6wwl64j4bxv0x4339n2dlck3rlg0z-shairport-sync-3.2.2/bin
patching script interpreter paths in /nix/store/irj6wwl64j4bxv0x4339n2dlck3rlg0z-shairport-sync-3.2.2
checking for references to /build in /nix/store/irj6wwl64j4bxv0x4339n2dlck3rlg0z-shairport-sync-3.2.2...
/nix/store/irj6wwl64j4bxv0x4339n2dlck3rlg0z-shairport-sync-3.2.2
```
