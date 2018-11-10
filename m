From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bftpd: 4.9 -> 5.0
Date: Sat, 10 Nov 2018 16:37:11 +0000
Message-ID: <50188.c437596713@nixpkgs.nixlore.dev>
In-Reply-To: <50188@nixpkgs.nixlore.dev>
References: <50188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50188#issuecomment-437596713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50188&attempt_id=c8e737b8-5eba-4246-a576-188fa5de656f)

Attempted: bftpd

Partial log (click to expand)
```
moving /nix/store/n562w4vl9sjb9c2bcghjhqkdgxf6896l-bftpd-5.0/man to /nix/store/n562w4vl9sjb9c2bcghjhqkdgxf6896l-bftpd-5.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/n562w4vl9sjb9c2bcghjhqkdgxf6896l-bftpd-5.0
shrinking /nix/store/n562w4vl9sjb9c2bcghjhqkdgxf6896l-bftpd-5.0/sbin/bftpd
gzipping man pages under /nix/store/n562w4vl9sjb9c2bcghjhqkdgxf6896l-bftpd-5.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n562w4vl9sjb9c2bcghjhqkdgxf6896l-bftpd-5.0/sbin
patching script interpreter paths in /nix/store/n562w4vl9sjb9c2bcghjhqkdgxf6896l-bftpd-5.0
checking for references to /build in /nix/store/n562w4vl9sjb9c2bcghjhqkdgxf6896l-bftpd-5.0...
moving /nix/store/n562w4vl9sjb9c2bcghjhqkdgxf6896l-bftpd-5.0/sbin/* to /nix/store/n562w4vl9sjb9c2bcghjhqkdgxf6896l-bftpd-5.0/bin
/nix/store/n562w4vl9sjb9c2bcghjhqkdgxf6896l-bftpd-5.0
```
