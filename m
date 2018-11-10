From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bftpd: 4.9 -> 5.0
Date: Sat, 10 Nov 2018 16:37:22 +0000
Message-ID: <50188.c437596727@nixpkgs.nixlore.dev>
In-Reply-To: <50188@nixpkgs.nixlore.dev>
References: <50188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50188#issuecomment-437596727
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50188&attempt_id=247dc854-5880-4f65-937c-392f3519f3d2)

Attempted: bftpd

Partial log (click to expand)
```
moving /nix/store/6mmzvslk7f1iyysmz3h1c76ycpg0s5mf-bftpd-5.0/man to /nix/store/6mmzvslk7f1iyysmz3h1c76ycpg0s5mf-bftpd-5.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/6mmzvslk7f1iyysmz3h1c76ycpg0s5mf-bftpd-5.0
shrinking /nix/store/6mmzvslk7f1iyysmz3h1c76ycpg0s5mf-bftpd-5.0/sbin/bftpd
gzipping man pages under /nix/store/6mmzvslk7f1iyysmz3h1c76ycpg0s5mf-bftpd-5.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6mmzvslk7f1iyysmz3h1c76ycpg0s5mf-bftpd-5.0/sbin
patching script interpreter paths in /nix/store/6mmzvslk7f1iyysmz3h1c76ycpg0s5mf-bftpd-5.0
checking for references to /build in /nix/store/6mmzvslk7f1iyysmz3h1c76ycpg0s5mf-bftpd-5.0...
moving /nix/store/6mmzvslk7f1iyysmz3h1c76ycpg0s5mf-bftpd-5.0/sbin/* to /nix/store/6mmzvslk7f1iyysmz3h1c76ycpg0s5mf-bftpd-5.0/bin
/nix/store/6mmzvslk7f1iyysmz3h1c76ycpg0s5mf-bftpd-5.0
```
