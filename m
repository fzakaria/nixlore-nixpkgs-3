From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: enable ssh agent sockets
Date: Sun, 04 Mar 2018 20:54:04 +0000
Message-ID: <36307.c370263103@nixpkgs.nixlore.dev>
In-Reply-To: <36307@nixpkgs.nixlore.dev>
References: <36307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36307#issuecomment-370263103
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36307&attempt_id=3be7d49d-7958-4659-a631-7e61bde0ebe4)

Partial log (click to expand)
```
shrinking /nix/store/hbrsnv9r13hngd0hc0s6ag3zxjfxlacx-keepassxc-2.3.0/bin/keepassxc-cli
shrinking /nix/store/hbrsnv9r13hngd0hc0s6ag3zxjfxlacx-keepassxc-2.3.0/bin/keepassxc
shrinking /nix/store/hbrsnv9r13hngd0hc0s6ag3zxjfxlacx-keepassxc-2.3.0/lib/keepassxc/libkeepassx-autotype-xcb.so
gzipping man pages under /nix/store/hbrsnv9r13hngd0hc0s6ag3zxjfxlacx-keepassxc-2.3.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hbrsnv9r13hngd0hc0s6ag3zxjfxlacx-keepassxc-2.3.0/lib  /nix/store/hbrsnv9r13hngd0hc0s6ag3zxjfxlacx-keepassxc-2.3.0/bin 
patching script interpreter paths in /nix/store/hbrsnv9r13hngd0hc0s6ag3zxjfxlacx-keepassxc-2.3.0
checking for references to /tmp/nix-build-keepassxc-2.3.0.drv-0 in /nix/store/hbrsnv9r13hngd0hc0s6ag3zxjfxlacx-keepassxc-2.3.0...
postPatchMkspecs
postPatchMkspecs
```
