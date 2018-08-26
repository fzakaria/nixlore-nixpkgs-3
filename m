From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Staging next
Date: Sun, 26 Aug 2018 10:27:54 +0000
Message-ID: <45643.c416028478@nixpkgs.nixlore.dev>
In-Reply-To: <45643@nixpkgs.nixlore.dev>
References: <45643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45643#issuecomment-416028478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45643&attempt_id=012e59ce-67e1-4b00-b433-22faee83e4ba)

Attempted: busybox, makeWrapper, strace, sudo

Partial log (click to expand)
```
shrinking /nix/store/av9cypgc6fmxnnn4yyb85knd6b6lxvhf-busybox-1.29.2/bin/busybox
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/av9cypgc6fmxnnn4yyb85knd6b6lxvhf-busybox-1.29.2/bin  /nix/store/av9cypgc6fmxnnn4yyb85knd6b6lxvhf-busybox-1.29.2/sbin
patching script interpreter paths in /nix/store/av9cypgc6fmxnnn4yyb85knd6b6lxvhf-busybox-1.29.2
checking for references to /build in /nix/store/av9cypgc6fmxnnn4yyb85knd6b6lxvhf-busybox-1.29.2...
moving /nix/store/av9cypgc6fmxnnn4yyb85knd6b6lxvhf-busybox-1.29.2/sbin/* to /nix/store/av9cypgc6fmxnnn4yyb85knd6b6lxvhf-busybox-1.29.2/bin
/nix/store/av9cypgc6fmxnnn4yyb85knd6b6lxvhf-busybox-1.29.2
/nix/store/v9h2j28f6nw4x5qahisax014ynaax6vw-hook
/nix/store/hh7wcvkschdb5qprqdh3i19syq2jj29p-strace-4.24
/nix/store/9zn23s8f4ciyr13rms035fmvx5jqhwy8-sudo-1.8.24
```
