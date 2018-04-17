From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cockroachdb: 1.1.5 -> 2.0.0
Date: Tue, 17 Apr 2018 23:12:03 +0000
Message-ID: <38662.c382186382@nixpkgs.nixlore.dev>
In-Reply-To: <38662@nixpkgs.nixlore.dev>
References: <38662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38662#issuecomment-382186382
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38662&attempt_id=888b2544-003d-4251-8ca6-75544d7232a5)

Attempted: cockroachdb

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rw52f8x4h0h39b7ndnhcbfxzwmxlv8cv-cockroach-2.0.0-bin
shrinking /nix/store/rw52f8x4h0h39b7ndnhcbfxzwmxlv8cv-cockroach-2.0.0-bin/bin/cockroach
gzipping man pages under /nix/store/rw52f8x4h0h39b7ndnhcbfxzwmxlv8cv-cockroach-2.0.0-bin/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rw52f8x4h0h39b7ndnhcbfxzwmxlv8cv-cockroach-2.0.0-bin/bin
patching script interpreter paths in /nix/store/rw52f8x4h0h39b7ndnhcbfxzwmxlv8cv-cockroach-2.0.0-bin
checking for references to /build in /nix/store/rw52f8x4h0h39b7ndnhcbfxzwmxlv8cv-cockroach-2.0.0-bin...
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
/nix/store/rw52f8x4h0h39b7ndnhcbfxzwmxlv8cv-cockroach-2.0.0-bin
```
