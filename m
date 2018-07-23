From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntlm: add support for darwin
Date: Mon, 23 Jul 2018 12:54:16 +0000
Message-ID: <43993.c407047785@nixpkgs.nixlore.dev>
In-Reply-To: <43993@nixpkgs.nixlore.dev>
References: <43993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43993#issuecomment-407047785
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43993&attempt_id=0fb1f851-ca26-46db-8e1c-701f554e2147)

Attempted: cntlm

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/9c2g0b0sn76186bjigvx7ii14bf1bgzj-cntlm-0.92.3/man to /nix/store/9c2g0b0sn76186bjigvx7ii14bf1bgzj-cntlm-0.92.3/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/9c2g0b0sn76186bjigvx7ii14bf1bgzj-cntlm-0.92.3
shrinking /nix/store/9c2g0b0sn76186bjigvx7ii14bf1bgzj-cntlm-0.92.3/bin/cntlm
gzipping man pages under /nix/store/9c2g0b0sn76186bjigvx7ii14bf1bgzj-cntlm-0.92.3/share/man/
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9c2g0b0sn76186bjigvx7ii14bf1bgzj-cntlm-0.92.3/bin
patching script interpreter paths in /nix/store/9c2g0b0sn76186bjigvx7ii14bf1bgzj-cntlm-0.92.3
checking for references to /build in /nix/store/9c2g0b0sn76186bjigvx7ii14bf1bgzj-cntlm-0.92.3...
/nix/store/9c2g0b0sn76186bjigvx7ii14bf1bgzj-cntlm-0.92.3
```
