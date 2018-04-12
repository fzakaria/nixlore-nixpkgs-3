From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnumake3: remove
Date: Thu, 12 Apr 2018 07:35:47 +0000
Message-ID: <37658.c380707729@nixpkgs.nixlore.dev>
In-Reply-To: <37658@nixpkgs.nixlore.dev>
References: <37658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37658#issuecomment-380707729
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37658&attempt_id=ee09a43d-9cf9-42a5-816e-363e7d76bae7)

Attempted: coq2html, coq_8_3, lensfun, ngrep

Partial log (click to expand)
```
gzipping man pages under /nix/store/ncy9vcjciwllifbrrsmi8vcmsjr6g9v9-coq-8.3pl4/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ncy9vcjciwllifbrrsmi8vcmsjr6g9v9-coq-8.3pl4/lib  /nix/store/ncy9vcjciwllifbrrsmi8vcmsjr6g9v9-coq-8.3pl4/bin
patching script interpreter paths in /nix/store/ncy9vcjciwllifbrrsmi8vcmsjr6g9v9-coq-8.3pl4
checking for references to /tmp/nix-build-coq-8.3pl4.drv-0 in /nix/store/ncy9vcjciwllifbrrsmi8vcmsjr6g9v9-coq-8.3pl4...
wrong ELF type
/nix/store/qa3l92bn2c9brq4hwfy4pn997qiw6vxf-coq2html-20170720
/nix/store/ncy9vcjciwllifbrrsmi8vcmsjr6g9v9-coq-8.3pl4
/nix/store/15drq11f04bcyjk9vawqa4bwrxfpziaa-lensfun-0.3.2
/nix/store/8pav53ayjx2092xp3i6w8kimkv4241pa-ngrep-1.47
```
