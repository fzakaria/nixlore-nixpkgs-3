From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: add completions and man page to package
Date: Thu, 15 Feb 2018 08:36:34 +0000
Message-ID: <34996.c365858348@nixpkgs.nixlore.dev>
In-Reply-To: <34996@nixpkgs.nixlore.dev>
References: <34996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34996#issuecomment-365858348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34996&attempt_id=fe1b4fd2-31ef-4dd3-895b-b34e5daadc61)

Partial log (click to expand)
```
cannot find section .dynamic
gzipping man pages under /nix/store/dhyqvg3rvbspa24v9qw70ccb8my1bpaf-restic-0.8.1-bin/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dhyqvg3rvbspa24v9qw70ccb8my1bpaf-restic-0.8.1-bin/bin
patching script interpreter paths in /nix/store/dhyqvg3rvbspa24v9qw70ccb8my1bpaf-restic-0.8.1-bin
head: write error: Broken pipe
checking for references to /build in /nix/store/dhyqvg3rvbspa24v9qw70ccb8my1bpaf-restic-0.8.1-bin...
cannot find section .dynamic
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
/nix/store/dhyqvg3rvbspa24v9qw70ccb8my1bpaf-restic-0.8.1-bin
```
