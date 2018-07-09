From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: use standardized equivalent for canonicalize_file_name
Date: Mon, 09 Jul 2018 20:50:34 +0000
Message-ID: <43267.c403616002@nixpkgs.nixlore.dev>
In-Reply-To: <43267@nixpkgs.nixlore.dev>
References: <43267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43267#issuecomment-403616002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43267&attempt_id=88e915af-c816-4d65-ba00-2da47889fce2)

Attempted: pciutils

Partial log (click to expand)
```
shrinking /nix/store/0qic1zzl0rwsq08wrq8393vn1z0rbw1a-pciutils-3.6.0/sbin/setpci
shrinking /nix/store/0qic1zzl0rwsq08wrq8393vn1z0rbw1a-pciutils-3.6.0/sbin/lspci
shrinking /nix/store/0qic1zzl0rwsq08wrq8393vn1z0rbw1a-pciutils-3.6.0/lib/libpci.so.3.6.0
gzipping man pages under /nix/store/0qic1zzl0rwsq08wrq8393vn1z0rbw1a-pciutils-3.6.0/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0qic1zzl0rwsq08wrq8393vn1z0rbw1a-pciutils-3.6.0/lib  /nix/store/0qic1zzl0rwsq08wrq8393vn1z0rbw1a-pciutils-3.6.0/sbin
patching script interpreter paths in /nix/store/0qic1zzl0rwsq08wrq8393vn1z0rbw1a-pciutils-3.6.0
checking for references to /build in /nix/store/0qic1zzl0rwsq08wrq8393vn1z0rbw1a-pciutils-3.6.0...
moving /nix/store/0qic1zzl0rwsq08wrq8393vn1z0rbw1a-pciutils-3.6.0/sbin/* to /nix/store/0qic1zzl0rwsq08wrq8393vn1z0rbw1a-pciutils-3.6.0/bin
/nix/store/0qic1zzl0rwsq08wrq8393vn1z0rbw1a-pciutils-3.6.0
```
