From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broken darwin packages (f)
Date: Tue, 25 Sep 2018 20:55:44 +0000
Message-ID: <47366.c424498449@nixpkgs.nixlore.dev>
In-Reply-To: <47366@nixpkgs.nixlore.dev>
References: <47366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47366#issuecomment-424498449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47366&attempt_id=1a05d45c-659e-42f0-9239-e7d2917a68a5)

Attempted: freedroidrpg

The following builds were skipped because they don't evaluate on x86_64-darwin: flpsed, fox

Partial log (click to expand)
```
test -z "/nix/store/kd3v7cfm951n3bx9mr7y0vkygzw3hk2n-freedroidrpg-0.16.1/share/man/man6" || /nix/store/4x7dp4fkx81bf1iw4kphpbfpick844rs-coreutils-8.29/bin/mkdir -p "/nix/store/kd3v7cfm951n3bx9mr7y0vkygzw3hk2n-freedroidrpg-0.16.1/share/man/man6"
 /nix/store/4x7dp4fkx81bf1iw4kphpbfpick844rs-coreutils-8.29/bin/install -c -m 644 freedroidRPG.6 '/nix/store/kd3v7cfm951n3bx9mr7y0vkygzw3hk2n-freedroidrpg-0.16.1/share/man/man6'
make[2]: Leaving directory '/private/tmp/nix-build-freedroidrpg-0.16.1.drv-0/freedroidrpg-0.16.1'
make[1]: Leaving directory '/private/tmp/nix-build-freedroidrpg-0.16.1.drv-0/freedroidrpg-0.16.1'
post-installation fixup
gzipping man pages under /nix/store/kd3v7cfm951n3bx9mr7y0vkygzw3hk2n-freedroidrpg-0.16.1/share/man/
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kd3v7cfm951n3bx9mr7y0vkygzw3hk2n-freedroidrpg-0.16.1/bin
patching script interpreter paths in /nix/store/kd3v7cfm951n3bx9mr7y0vkygzw3hk2n-freedroidrpg-0.16.1
/nix/store/kd3v7cfm951n3bx9mr7y0vkygzw3hk2n-freedroidrpg-0.16.1
```
