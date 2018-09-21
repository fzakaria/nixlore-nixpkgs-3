From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: 0.4.0 -> 0.4.1
Date: Fri, 21 Sep 2018 17:31:50 +0000
Message-ID: <47140.c423614421@nixpkgs.nixlore.dev>
In-Reply-To: <47140@nixpkgs.nixlore.dev>
References: <47140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47140#issuecomment-423614421
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47140&attempt_id=b94f499b-57c5-4781-98d6-fdb8146d81b4)

Attempted: zathura

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xbjc9z3w7g5x5ms2xd976j1gqcpf7zfr-zathura-pdf-mupdf-0.3.3
shrinking /nix/store/xbjc9z3w7g5x5ms2xd976j1gqcpf7zfr-zathura-pdf-mupdf-0.3.3/lib/zathura/libpdf-mupdf.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xbjc9z3w7g5x5ms2xd976j1gqcpf7zfr-zathura-pdf-mupdf-0.3.3/lib
patching script interpreter paths in /nix/store/xbjc9z3w7g5x5ms2xd976j1gqcpf7zfr-zathura-pdf-mupdf-0.3.3
checking for references to /build in /nix/store/xbjc9z3w7g5x5ms2xd976j1gqcpf7zfr-zathura-pdf-mupdf-0.3.3...
building '/nix/store/0li0fck31hlbgnmcvc8j6sbxqyz6sydj-zathura-with-plugins-0.4.1.drv'...
/nix/store/rn6pa6q8q32hs30j57rl7pbp7qcfxqfy-zathura-with-plugins-0.4.1
```
