From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add pcre2 as build dep for searching in journalctl
Date: Mon, 30 Apr 2018 01:40:25 +0000
Message-ID: <39698.c385299408@nixpkgs.nixlore.dev>
In-Reply-To: <39698@nixpkgs.nixlore.dev>
References: <39698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39698#issuecomment-385299408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39698&attempt_id=aa2caf83-51c0-42e4-8b15-8a223038b50f)

Attempted: systemd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vjklgnf9zj59sf4lbrpdgra0d761g1x1-systemd-238-man
gzipping man pages under /nix/store/vjklgnf9zj59sf4lbrpdgra0d761g1x1-systemd-238-man/share/man/
strip is /nix/store/fzj1a9khx6wwp3zlf8lkf6kv17x1g5gb-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vjklgnf9zj59sf4lbrpdgra0d761g1x1-systemd-238-man
checking for references to /build in /nix/store/vjklgnf9zj59sf4lbrpdgra0d761g1x1-systemd-238-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/g98i9qxlb7p0bfyx89px51p0rihgacg9-systemd-238-dev
strip is /nix/store/fzj1a9khx6wwp3zlf8lkf6kv17x1g5gb-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g98i9qxlb7p0bfyx89px51p0rihgacg9-systemd-238-dev/lib
patching script interpreter paths in /nix/store/g98i9qxlb7p0bfyx89px51p0rihgacg9-systemd-238-dev
checking for references to /build in /nix/store/g98i9qxlb7p0bfyx89px51p0rihgacg9-systemd-238-dev...
```
