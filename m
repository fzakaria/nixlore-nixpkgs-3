From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: use standardized equivalent for canonicalize_file_name
Date: Mon, 09 Jul 2018 22:24:51 +0000
Message-ID: <43267.c403639596@nixpkgs.nixlore.dev>
In-Reply-To: <43267@nixpkgs.nixlore.dev>
References: <43267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43267#issuecomment-403639596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43267&attempt_id=866a8774-7bca-4aeb-8520-8d4ae154f7b5)

Attempted: pkgsMusl.pciutils

Partial log (click to expand)
```
shrinking /nix/store/n4855h0kqzb8yjs17shqg237r4q31hgx-pciutils-3.6.0/sbin/setpci
shrinking /nix/store/n4855h0kqzb8yjs17shqg237r4q31hgx-pciutils-3.6.0/sbin/lspci
shrinking /nix/store/n4855h0kqzb8yjs17shqg237r4q31hgx-pciutils-3.6.0/lib/libpci.so.3.6.0
gzipping man pages under /nix/store/n4855h0kqzb8yjs17shqg237r4q31hgx-pciutils-3.6.0/share/man/
strip is /nix/store/5ihkpxfwb2s4k92pdl82pg9k7dbr99k6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n4855h0kqzb8yjs17shqg237r4q31hgx-pciutils-3.6.0/lib  /nix/store/n4855h0kqzb8yjs17shqg237r4q31hgx-pciutils-3.6.0/sbin
patching script interpreter paths in /nix/store/n4855h0kqzb8yjs17shqg237r4q31hgx-pciutils-3.6.0
checking for references to /build in /nix/store/n4855h0kqzb8yjs17shqg237r4q31hgx-pciutils-3.6.0...
moving /nix/store/n4855h0kqzb8yjs17shqg237r4q31hgx-pciutils-3.6.0/sbin/* to /nix/store/n4855h0kqzb8yjs17shqg237r4q31hgx-pciutils-3.6.0/bin
/nix/store/n4855h0kqzb8yjs17shqg237r4q31hgx-pciutils-3.6.0
```
