From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleuthkit: 4.6.1 -> 4.6.2
Date: Thu, 16 Aug 2018 19:28:26 +0000
Message-ID: <45135.c413658349@nixpkgs.nixlore.dev>
In-Reply-To: <45135@nixpkgs.nixlore.dev>
References: <45135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45135#issuecomment-413658349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45135&attempt_id=423b7b66-ca1e-4e61-8112-713b83c057b8)

Attempted: sleuthkit

Partial log (click to expand)
```
shrinking /nix/store/pwyxkcxlgkpj9q1wz4x0j3v1a7r8ljkx-sleuthkit-4.6.2/bin/img_cat
gzipping man pages under /nix/store/pwyxkcxlgkpj9q1wz4x0j3v1a7r8ljkx-sleuthkit-4.6.2/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pwyxkcxlgkpj9q1wz4x0j3v1a7r8ljkx-sleuthkit-4.6.2/lib  /nix/store/pwyxkcxlgkpj9q1wz4x0j3v1a7r8ljkx-sleuthkit-4.6.2/bin
patching script interpreter paths in /nix/store/pwyxkcxlgkpj9q1wz4x0j3v1a7r8ljkx-sleuthkit-4.6.2
basename: invalid option -- 'w'
Try 'basename --help' for more information.
basename: invalid option -- 'w'
Try 'basename --help' for more information.
checking for references to /build in /nix/store/pwyxkcxlgkpj9q1wz4x0j3v1a7r8ljkx-sleuthkit-4.6.2...
```
