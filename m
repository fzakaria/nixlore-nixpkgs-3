From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: 6.14.2 -> 6.14.3, 8.11.2 -> 8.11.3, 9.11.1 -> 9.11.2
Date: Mon, 18 Jun 2018 09:25:17 +0000
Message-ID: <42089.c397994702@nixpkgs.nixlore.dev>
In-Reply-To: <42089@nixpkgs.nixlore.dev>
References: <42089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42089#issuecomment-397994702
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42089&attempt_id=11eb79fb-6c59-468a-80fb-d8446b80b4fd)

Attempted: nodejs-6_x

Partial log (click to expand)
```
/nix/store/ngn0qbni7bay7zhgyiwk083nlfbd1jp6-nodejs-6.14.3/lib/node_modules/npm/node_modules/rimraf/bin.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/ngn0qbni7bay7zhgyiwk083nlfbd1jp6-nodejs-6.14.3/bin/node"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ngn0qbni7bay7zhgyiwk083nlfbd1jp6-nodejs-6.14.3
shrinking /nix/store/ngn0qbni7bay7zhgyiwk083nlfbd1jp6-nodejs-6.14.3/bin/node
gzipping man pages under /nix/store/ngn0qbni7bay7zhgyiwk083nlfbd1jp6-nodejs-6.14.3/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ngn0qbni7bay7zhgyiwk083nlfbd1jp6-nodejs-6.14.3/lib  /nix/store/ngn0qbni7bay7zhgyiwk083nlfbd1jp6-nodejs-6.14.3/bin
patching script interpreter paths in /nix/store/ngn0qbni7bay7zhgyiwk083nlfbd1jp6-nodejs-6.14.3
checking for references to /build in /nix/store/ngn0qbni7bay7zhgyiwk083nlfbd1jp6-nodejs-6.14.3...
/nix/store/ngn0qbni7bay7zhgyiwk083nlfbd1jp6-nodejs-6.14.3
```
