From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afflib: use python3
Date: Fri, 03 Aug 2018 16:14:05 +0000
Message-ID: <44410.c410302540@nixpkgs.nixlore.dev>
In-Reply-To: <44410@nixpkgs.nixlore.dev>
References: <44410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44410#issuecomment-410302540
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44410&attempt_id=24cc4393-199a-4989-9082-b1f340492132)

Attempted: afflib

Partial log (click to expand)
```
shrinking /nix/store/qpwzgrhzd789bwhnx9pjnpkcq6wpslx9-afflib-3.7.16/bin/affconvert
shrinking /nix/store/qpwzgrhzd789bwhnx9pjnpkcq6wpslx9-afflib-3.7.16/bin/affcompare
shrinking /nix/store/qpwzgrhzd789bwhnx9pjnpkcq6wpslx9-afflib-3.7.16/bin/affcat
shrinking /nix/store/qpwzgrhzd789bwhnx9pjnpkcq6wpslx9-afflib-3.7.16/lib/libafflib.so.0.0.0
gzipping man pages under /nix/store/qpwzgrhzd789bwhnx9pjnpkcq6wpslx9-afflib-3.7.16/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qpwzgrhzd789bwhnx9pjnpkcq6wpslx9-afflib-3.7.16/lib  /nix/store/qpwzgrhzd789bwhnx9pjnpkcq6wpslx9-afflib-3.7.16/bin
patching script interpreter paths in /nix/store/qpwzgrhzd789bwhnx9pjnpkcq6wpslx9-afflib-3.7.16
checking for references to /build in /nix/store/qpwzgrhzd789bwhnx9pjnpkcq6wpslx9-afflib-3.7.16...
/nix/store/qpwzgrhzd789bwhnx9pjnpkcq6wpslx9-afflib-3.7.16
```
