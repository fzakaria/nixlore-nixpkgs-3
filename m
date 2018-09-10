From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.29.2 -> 1.29.3
Date: Mon, 10 Sep 2018 02:20:30 +0000
Message-ID: <46458.c419768668@nixpkgs.nixlore.dev>
In-Reply-To: <46458@nixpkgs.nixlore.dev>
References: <46458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46458#issuecomment-419768668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46458&attempt_id=71aeb388-4637-4a56-9f0f-98771246d798)

Attempted: busybox

Partial log (click to expand)
```

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f3xa9wc8g7qms30q7bqzfmwwppngkknp-busybox-1.29.3
shrinking /nix/store/f3xa9wc8g7qms30q7bqzfmwwppngkknp-busybox-1.29.3/bin/busybox
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f3xa9wc8g7qms30q7bqzfmwwppngkknp-busybox-1.29.3/bin  /nix/store/f3xa9wc8g7qms30q7bqzfmwwppngkknp-busybox-1.29.3/sbin
patching script interpreter paths in /nix/store/f3xa9wc8g7qms30q7bqzfmwwppngkknp-busybox-1.29.3
checking for references to /build in /nix/store/f3xa9wc8g7qms30q7bqzfmwwppngkknp-busybox-1.29.3...
moving /nix/store/f3xa9wc8g7qms30q7bqzfmwwppngkknp-busybox-1.29.3/sbin/* to /nix/store/f3xa9wc8g7qms30q7bqzfmwwppngkknp-busybox-1.29.3/bin
/nix/store/f3xa9wc8g7qms30q7bqzfmwwppngkknp-busybox-1.29.3
```
