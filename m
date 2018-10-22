From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libowfat: 0.31 -> 0.32
Date: Mon, 22 Oct 2018 20:36:33 +0000
Message-ID: <48414.c431975029@nixpkgs.nixlore.dev>
In-Reply-To: <48414@nixpkgs.nixlore.dev>
References: <48414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48414#issuecomment-431975029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48414&attempt_id=42d6b5be-8f05-4994-9597-f03bad2ef401)

Attempted: libowfat

Partial log (click to expand)
```
install -m 644 libowfat.a /nix/store/a0bk2jm77xkimay6p1wjdpba5aai91q6-libowfat-0.32/lib
post-installation fixup
moving /nix/store/a0bk2jm77xkimay6p1wjdpba5aai91q6-libowfat-0.32/man to /nix/store/a0bk2jm77xkimay6p1wjdpba5aai91q6-libowfat-0.32/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/a0bk2jm77xkimay6p1wjdpba5aai91q6-libowfat-0.32
gzipping man pages under /nix/store/a0bk2jm77xkimay6p1wjdpba5aai91q6-libowfat-0.32/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a0bk2jm77xkimay6p1wjdpba5aai91q6-libowfat-0.32/lib
patching script interpreter paths in /nix/store/a0bk2jm77xkimay6p1wjdpba5aai91q6-libowfat-0.32
checking for references to /build in /nix/store/a0bk2jm77xkimay6p1wjdpba5aai91q6-libowfat-0.32...
/nix/store/a0bk2jm77xkimay6p1wjdpba5aai91q6-libowfat-0.32
```
