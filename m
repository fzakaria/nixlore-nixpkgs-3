From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xbacklight: 1.2.1 -> 1.2.2
Date: Fri, 06 Jul 2018 09:23:19 +0000
Message-ID: <43101.c402979847@nixpkgs.nixlore.dev>
In-Reply-To: <43101@nixpkgs.nixlore.dev>
References: <43101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43101#issuecomment-402979847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43101&attempt_id=14a7be82-93f1-4566-af8c-8c5ec6be0eb2)

Attempted: xorg.xbacklight

Partial log (click to expand)
```
propagating requisites
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7nm849vkxsxif5l4j19d8dfg23w7bwmz-xbacklight-1.2.2
shrinking /nix/store/7nm849vkxsxif5l4j19d8dfg23w7bwmz-xbacklight-1.2.2/bin/xbacklight
gzipping man pages under /nix/store/7nm849vkxsxif5l4j19d8dfg23w7bwmz-xbacklight-1.2.2/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7nm849vkxsxif5l4j19d8dfg23w7bwmz-xbacklight-1.2.2/bin
patching script interpreter paths in /nix/store/7nm849vkxsxif5l4j19d8dfg23w7bwmz-xbacklight-1.2.2
checking for references to /build in /nix/store/7nm849vkxsxif5l4j19d8dfg23w7bwmz-xbacklight-1.2.2...
/nix/store/7nm849vkxsxif5l4j19d8dfg23w7bwmz-xbacklight-1.2.2
```
