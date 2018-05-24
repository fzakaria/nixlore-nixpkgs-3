From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: 1.28.3 -> 1.28.4, fix fsck exit code
Date: Thu, 24 May 2018 14:20:07 +0000
Message-ID: <41024.c391732547@nixpkgs.nixlore.dev>
In-Reply-To: <41024@nixpkgs.nixlore.dev>
References: <41024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41024#issuecomment-391732547
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41024&attempt_id=1874ca76-c682-45f7-ae7e-9e56a88a1099)

Attempted: busybox

Partial log (click to expand)
```

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d053gszpdbz82c7h4immw4h8vc5nf3yn-busybox-1.28.4
shrinking /nix/store/d053gszpdbz82c7h4immw4h8vc5nf3yn-busybox-1.28.4/bin/busybox
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d053gszpdbz82c7h4immw4h8vc5nf3yn-busybox-1.28.4/bin  /nix/store/d053gszpdbz82c7h4immw4h8vc5nf3yn-busybox-1.28.4/sbin
patching script interpreter paths in /nix/store/d053gszpdbz82c7h4immw4h8vc5nf3yn-busybox-1.28.4
checking for references to /build in /nix/store/d053gszpdbz82c7h4immw4h8vc5nf3yn-busybox-1.28.4...
moving /nix/store/d053gszpdbz82c7h4immw4h8vc5nf3yn-busybox-1.28.4/sbin/* to /nix/store/d053gszpdbz82c7h4immw4h8vc5nf3yn-busybox-1.28.4/bin
/nix/store/d053gszpdbz82c7h4immw4h8vc5nf3yn-busybox-1.28.4
```
