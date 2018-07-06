From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndctl: fix build w/musl using patch from upstream
Date: Fri, 06 Jul 2018 03:49:18 +0000
Message-ID: <43095.c402917621@nixpkgs.nixlore.dev>
In-Reply-To: <43095@nixpkgs.nixlore.dev>
References: <43095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43095#issuecomment-402917621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43095&attempt_id=38687965-9872-43a2-bc18-f3c3047dfaff)

Attempted: libndctl

Partial log (click to expand)
```
gzipping man pages under /nix/store/f7cgadfmxh2ndm1v8ghi155x8f283qqw-libndctl-61.1-man/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/f7cgadfmxh2ndm1v8ghi155x8f283qqw-libndctl-61.1-man
checking for references to /build in /nix/store/f7cgadfmxh2ndm1v8ghi155x8f283qqw-libndctl-61.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/7fjadca894gqmagfbl3ysj3w8x88plaz-libndctl-61.1-dev
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7fjadca894gqmagfbl3ysj3w8x88plaz-libndctl-61.1-dev/lib
patching script interpreter paths in /nix/store/7fjadca894gqmagfbl3ysj3w8x88plaz-libndctl-61.1-dev
checking for references to /build in /nix/store/7fjadca894gqmagfbl3ysj3w8x88plaz-libndctl-61.1-dev...
/nix/store/igd2r0l29kbcsbqgm8py6s9fy615g9yv-libndctl-61.1
```
