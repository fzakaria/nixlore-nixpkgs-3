From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecm: 6.4.4 -> 7.0.4
Date: Sun, 18 Mar 2018 11:52:43 +0000
Message-ID: <36435.c373992277@nixpkgs.nixlore.dev>
In-Reply-To: <36435@nixpkgs.nixlore.dev>
References: <36435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36435#issuecomment-373992277
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36435&attempt_id=b9e7ec2e-81f9-40b0-a620-c845d552200d)

Attempted: ecm

Partial log (click to expand)
```
make[1]: Leaving directory '/build/ecm-7.0.4'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/27q3baz42i39dz0wipk5abf84fl6l8xq-ecm-7.0.4
shrinking /nix/store/27q3baz42i39dz0wipk5abf84fl6l8xq-ecm-7.0.4/bin/ecm
gzipping man pages under /nix/store/27q3baz42i39dz0wipk5abf84fl6l8xq-ecm-7.0.4/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/27q3baz42i39dz0wipk5abf84fl6l8xq-ecm-7.0.4/lib  /nix/store/27q3baz42i39dz0wipk5abf84fl6l8xq-ecm-7.0.4/bin
patching script interpreter paths in /nix/store/27q3baz42i39dz0wipk5abf84fl6l8xq-ecm-7.0.4
checking for references to /build in /nix/store/27q3baz42i39dz0wipk5abf84fl6l8xq-ecm-7.0.4...
/nix/store/27q3baz42i39dz0wipk5abf84fl6l8xq-ecm-7.0.4
```
