From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgsf: 1.14.41 -> 1.14.42
Date: Tue, 27 Feb 2018 05:37:26 +0000
Message-ID: <35772.c368753563@nixpkgs.nixlore.dev>
In-Reply-To: <35772@nixpkgs.nixlore.dev>
References: <35772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35772#issuecomment-368753563
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35772&attempt_id=ea1f8df8-c319-4fa8-8783-9f5b59461dec)

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/g01i841hrjsbi2qwz0pp2f43qy77i2yh-libgsf-1.14.42/share': Directory not empty
Patching '/nix/store/amfhlaj86vzfsp250pblf2pyah1kcy2q-libgsf-1.14.42-dev/lib/pkgconfig/libgsf-1.pc' includedir to output /nix/store/amfhlaj86vzfsp250pblf2pyah1kcy2q-libgsf-1.14.42-dev
gzipping man pages under /nix/store/g01i841hrjsbi2qwz0pp2f43qy77i2yh-libgsf-1.14.42/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/g01i841hrjsbi2qwz0pp2f43qy77i2yh-libgsf-1.14.42/lib  /nix/store/g01i841hrjsbi2qwz0pp2f43qy77i2yh-libgsf-1.14.42/bin
patching script interpreter paths in /nix/store/g01i841hrjsbi2qwz0pp2f43qy77i2yh-libgsf-1.14.42
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/amfhlaj86vzfsp250pblf2pyah1kcy2q-libgsf-1.14.42-dev/lib
patching script interpreter paths in /nix/store/amfhlaj86vzfsp250pblf2pyah1kcy2q-libgsf-1.14.42-dev
/nix/store/g01i841hrjsbi2qwz0pp2f43qy77i2yh-libgsf-1.14.42
```
