From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: 9.24 -> 9.25
Date: Fri, 05 Oct 2018 21:27:22 +0000
Message-ID: <47934.c427503638@nixpkgs.nixlore.dev>
In-Reply-To: <47934@nixpkgs.nixlore.dev>
References: <47934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47934#issuecomment-427503638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47934&attempt_id=bd24b324-4f56-4c8b-b230-4cf85363b23e)

Attempted: ghostscript

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/qpnbf27272ai5bxcwhgqlyhbbb8c12j0-ghostscript-9.25-man
gzipping man pages under /nix/store/qpnbf27272ai5bxcwhgqlyhbbb8c12j0-ghostscript-9.25-man/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qpnbf27272ai5bxcwhgqlyhbbb8c12j0-ghostscript-9.25-man
checking for references to /build in /nix/store/qpnbf27272ai5bxcwhgqlyhbbb8c12j0-ghostscript-9.25-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/bcv3wx60chx4h7hm38f0plvbf2yrksx5-ghostscript-9.25-doc
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/bcv3wx60chx4h7hm38f0plvbf2yrksx5-ghostscript-9.25-doc
checking for references to /build in /nix/store/bcv3wx60chx4h7hm38f0plvbf2yrksx5-ghostscript-9.25-doc...
/nix/store/rn30qcdmhj0d0mv34xci6gcmkbhzsbs9-ghostscript-9.25
```
