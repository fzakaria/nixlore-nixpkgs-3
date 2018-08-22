From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.29.1 -> 1.29.2
Date: Wed, 22 Aug 2018 21:30:35 +0000
Message-ID: <45473.c415187374@nixpkgs.nixlore.dev>
In-Reply-To: <45473@nixpkgs.nixlore.dev>
References: <45473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45473#issuecomment-415187374
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45473&attempt_id=73a36e9c-91c3-4103-9989-f2cce0f00cb9)

Attempted: busybox

Partial log (click to expand)
```

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/av9cypgc6fmxnnn4yyb85knd6b6lxvhf-busybox-1.29.2
shrinking /nix/store/av9cypgc6fmxnnn4yyb85knd6b6lxvhf-busybox-1.29.2/bin/busybox
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/av9cypgc6fmxnnn4yyb85knd6b6lxvhf-busybox-1.29.2/bin  /nix/store/av9cypgc6fmxnnn4yyb85knd6b6lxvhf-busybox-1.29.2/sbin
patching script interpreter paths in /nix/store/av9cypgc6fmxnnn4yyb85knd6b6lxvhf-busybox-1.29.2
checking for references to /build in /nix/store/av9cypgc6fmxnnn4yyb85knd6b6lxvhf-busybox-1.29.2...
moving /nix/store/av9cypgc6fmxnnn4yyb85knd6b6lxvhf-busybox-1.29.2/sbin/* to /nix/store/av9cypgc6fmxnnn4yyb85knd6b6lxvhf-busybox-1.29.2/bin
/nix/store/av9cypgc6fmxnnn4yyb85knd6b6lxvhf-busybox-1.29.2
```
