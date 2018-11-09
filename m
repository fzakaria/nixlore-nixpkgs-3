From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: 2018.09.04 -> 2018.10.27
Date: Fri, 09 Nov 2018 23:48:21 +0000
Message-ID: <50086.c437530793@nixpkgs.nixlore.dev>
In-Reply-To: <50086@nixpkgs.nixlore.dev>
References: <50086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50086#issuecomment-437530793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50086&attempt_id=04669cbd-7bd3-4c94-9d84-4c51fa1c1871)

Attempted: kakoune

Partial log (click to expand)
```
install -m 0644 ../doc/kak.1.gz /nix/store/yqnqmmpnlx266phmr2i09ck1m6wwisqg-kakoune-unstable-2018.10.27/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yqnqmmpnlx266phmr2i09ck1m6wwisqg-kakoune-unstable-2018.10.27
shrinking /nix/store/yqnqmmpnlx266phmr2i09ck1m6wwisqg-kakoune-unstable-2018.10.27/bin/kak
gzipping man pages under /nix/store/yqnqmmpnlx266phmr2i09ck1m6wwisqg-kakoune-unstable-2018.10.27/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yqnqmmpnlx266phmr2i09ck1m6wwisqg-kakoune-unstable-2018.10.27/bin
patching script interpreter paths in /nix/store/yqnqmmpnlx266phmr2i09ck1m6wwisqg-kakoune-unstable-2018.10.27
checking for references to /build in /nix/store/yqnqmmpnlx266phmr2i09ck1m6wwisqg-kakoune-unstable-2018.10.27...
/nix/store/yqnqmmpnlx266phmr2i09ck1m6wwisqg-kakoune-unstable-2018.10.27
```
