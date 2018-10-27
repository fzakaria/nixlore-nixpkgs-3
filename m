From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-slim-10_x: 10.12.0 -> 11.0.0
Date: Sat, 27 Oct 2018 04:10:06 +0000
Message-ID: <49207.c433588835@nixpkgs.nixlore.dev>
In-Reply-To: <49207@nixpkgs.nixlore.dev>
References: <49207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49207#issuecomment-433588835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49207&attempt_id=42e0037c-8967-40a5-9f00-869836030318)

Attempted: nodejs-slim-10_x

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/d2bi9kxxkisapvpp3hjrbj0vbv9d3wk5-nodejs-slim-11.0.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d2bi9kxxkisapvpp3hjrbj0vbv9d3wk5-nodejs-slim-11.0.0
shrinking /nix/store/d2bi9kxxkisapvpp3hjrbj0vbv9d3wk5-nodejs-slim-11.0.0/bin/node
gzipping man pages under /nix/store/d2bi9kxxkisapvpp3hjrbj0vbv9d3wk5-nodejs-slim-11.0.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d2bi9kxxkisapvpp3hjrbj0vbv9d3wk5-nodejs-slim-11.0.0/bin
patching script interpreter paths in /nix/store/d2bi9kxxkisapvpp3hjrbj0vbv9d3wk5-nodejs-slim-11.0.0
checking for references to /build in /nix/store/d2bi9kxxkisapvpp3hjrbj0vbv9d3wk5-nodejs-slim-11.0.0...
/nix/store/d2bi9kxxkisapvpp3hjrbj0vbv9d3wk5-nodejs-slim-11.0.0
```
