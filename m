From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: 0.171 -> 0.172
Date: Sun, 17 Jun 2018 01:34:28 +0000
Message-ID: <42120.c397848617@nixpkgs.nixlore.dev>
In-Reply-To: <42120@nixpkgs.nixlore.dev>
References: <42120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42120#issuecomment-397848617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42120&attempt_id=17ff6f43-1061-4bb5-b191-a45a52f1a60b)

Attempted: elfutils

Partial log (click to expand)
```
shrinking /nix/store/dvifvpdjhv2fa888ra3jk6lzk5kixisl-elfutils-0.172/bin/eu-ar
shrinking /nix/store/dvifvpdjhv2fa888ra3jk6lzk5kixisl-elfutils-0.172/bin/eu-unstrip
shrinking /nix/store/dvifvpdjhv2fa888ra3jk6lzk5kixisl-elfutils-0.172/bin/eu-stack
shrinking /nix/store/dvifvpdjhv2fa888ra3jk6lzk5kixisl-elfutils-0.172/bin/eu-elfcompress
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dvifvpdjhv2fa888ra3jk6lzk5kixisl-elfutils-0.172/lib  /nix/store/dvifvpdjhv2fa888ra3jk6lzk5kixisl-elfutils-0.172/bin
patching script interpreter paths in /nix/store/dvifvpdjhv2fa888ra3jk6lzk5kixisl-elfutils-0.172
/nix/store/dvifvpdjhv2fa888ra3jk6lzk5kixisl-elfutils-0.172/bin/eu-make-debug-archive: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/dvifvpdjhv2fa888ra3jk6lzk5kixisl-elfutils-0.172...
/nix/store/dvifvpdjhv2fa888ra3jk6lzk5kixisl-elfutils-0.172
```
