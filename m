From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: 2.8.3 -> 2.8.4
Date: Sun, 24 Jun 2018 14:00:18 +0000
Message-ID: <42527.c399758773@nixpkgs.nixlore.dev>
In-Reply-To: <42527@nixpkgs.nixlore.dev>
References: <42527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42527#issuecomment-399758773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42527&attempt_id=a9c94932-7bcf-4261-aee9-998bfaa23a96)

Attempted: audit

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/4n9jj2mfcd2s3x11cgrk7vki1w4x1fx1-audit-2.8.4/lib
patching script interpreter paths in /nix/store/4n9jj2mfcd2s3x11cgrk7vki1w4x1fx1-audit-2.8.4
/nix/store/4n9jj2mfcd2s3x11cgrk7vki1w4x1fx1-audit-2.8.4/etc/rc.d/init.d/auditd: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/4n9jj2mfcd2s3x11cgrk7vki1w4x1fx1-audit-2.8.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/l31sgavc8g9yb0g1wfd4g1ymf4mi80zx-audit-2.8.4-man
gzipping man pages under /nix/store/l31sgavc8g9yb0g1wfd4g1ymf4mi80zx-audit-2.8.4-man/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/l31sgavc8g9yb0g1wfd4g1ymf4mi80zx-audit-2.8.4-man
checking for references to /build in /nix/store/l31sgavc8g9yb0g1wfd4g1ymf4mi80zx-audit-2.8.4-man...
/nix/store/kj2zznslh7agqdcmqpkcqvpidrzw12jz-audit-2.8.4-bin
```
