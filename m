From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: 0.7 -> 0.8
Date: Sun, 23 Sep 2018 12:43:03 +0000
Message-ID: <47217.c423813871@nixpkgs.nixlore.dev>
In-Reply-To: <47217@nixpkgs.nixlore.dev>
References: <47217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47217#issuecomment-423813871
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47217&attempt_id=9059de2c-3d23-489a-b767-bd3911ab8f8d)

Attempted: iwd

Partial log (click to expand)
```
wrapping `/nix/store/zffndcyd3qkh1b7qhpbbnff4rmqwrdw2-iwd-0.8/bin/connect-network'...
shrinking RPATHs of ELF executables and libraries in /nix/store/zffndcyd3qkh1b7qhpbbnff4rmqwrdw2-iwd-0.8
shrinking /nix/store/zffndcyd3qkh1b7qhpbbnff4rmqwrdw2-iwd-0.8/libexec/iwd
shrinking /nix/store/zffndcyd3qkh1b7qhpbbnff4rmqwrdw2-iwd-0.8/bin/iwmon
shrinking /nix/store/zffndcyd3qkh1b7qhpbbnff4rmqwrdw2-iwd-0.8/bin/iwctl
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zffndcyd3qkh1b7qhpbbnff4rmqwrdw2-iwd-0.8/lib  /nix/store/zffndcyd3qkh1b7qhpbbnff4rmqwrdw2-iwd-0.8/libexec  /nix/store/zffndcyd3qkh1b7qhpbbnff4rmqwrdw2-iwd-0.8/bin
patching script interpreter paths in /nix/store/zffndcyd3qkh1b7qhpbbnff4rmqwrdw2-iwd-0.8
checking for references to /build in /nix/store/zffndcyd3qkh1b7qhpbbnff4rmqwrdw2-iwd-0.8...
/nix/store/zffndcyd3qkh1b7qhpbbnff4rmqwrdw2-iwd-0.8
```
