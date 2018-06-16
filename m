From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktorrent: fix build with Qt 5.11
Date: Sat, 16 Jun 2018 00:18:55 +0000
Message-ID: <42071.c397771846@nixpkgs.nixlore.dev>
In-Reply-To: <42071@nixpkgs.nixlore.dev>
References: <42071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42071#issuecomment-397771846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42071&attempt_id=27cb546b-8e4c-45e7-8b73-5657f65f5600)

Attempted: ktorrent

Partial log (click to expand)
```
shrinking /nix/store/8lrdajxp0lay65ly1lrbwgsw00y0x0kj-ktorrent-5.1.0/bin/ktorrent
shrinking /nix/store/8lrdajxp0lay65ly1lrbwgsw00y0x0kj-ktorrent-5.1.0/bin/ktupnptest
shrinking /nix/store/8lrdajxp0lay65ly1lrbwgsw00y0x0kj-ktorrent-5.1.0/bin/ktmagnetdownloader
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8lrdajxp0lay65ly1lrbwgsw00y0x0kj-ktorrent-5.1.0/lib  /nix/store/8lrdajxp0lay65ly1lrbwgsw00y0x0kj-ktorrent-5.1.0/bin
patching script interpreter paths in /nix/store/8lrdajxp0lay65ly1lrbwgsw00y0x0kj-ktorrent-5.1.0
checking for references to /build in /nix/store/8lrdajxp0lay65ly1lrbwgsw00y0x0kj-ktorrent-5.1.0...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
```
