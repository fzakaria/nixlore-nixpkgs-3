From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix hydron service, update hydron and meguca
Date: Thu, 16 Aug 2018 07:24:55 +0000
Message-ID: <45098.c413451545@nixpkgs.nixlore.dev>
In-Reply-To: <45098@nixpkgs.nixlore.dev>
References: <45098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45098#issuecomment-413451545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45098&attempt_id=58ea6afd-15b4-4715-8bed-0efe2075ab81)

Attempted: hydron

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8dhkypilai7j4w32nc37rxmaly2klkgh-hydron-unstable-2018-08-15-bin
shrinking /nix/store/8dhkypilai7j4w32nc37rxmaly2klkgh-hydron-unstable-2018-08-15-bin/bin/hydron
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8dhkypilai7j4w32nc37rxmaly2klkgh-hydron-unstable-2018-08-15-bin/bin
patching script interpreter paths in /nix/store/8dhkypilai7j4w32nc37rxmaly2klkgh-hydron-unstable-2018-08-15-bin
checking for references to /build in /nix/store/8dhkypilai7j4w32nc37rxmaly2klkgh-hydron-unstable-2018-08-15-bin...
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
/nix/store/8dhkypilai7j4w32nc37rxmaly2klkgh-hydron-unstable-2018-08-15-bin
```
