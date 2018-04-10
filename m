From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 9.10.1 -> 9.11.1
Date: Tue, 10 Apr 2018 08:24:40 +0000
Message-ID: <38641.c380016867@nixpkgs.nixlore.dev>
In-Reply-To: <38641@nixpkgs.nixlore.dev>
References: <38641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38641#issuecomment-380016867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38641&attempt_id=2b831f48-07f2-4a06-bc7b-8b70d1274d64)

Attempted: nodejs-slim-9_x

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/5hi07gzcg78yl7k30nhsg3szddzqyhmx-nodejs-slim-9.11.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5hi07gzcg78yl7k30nhsg3szddzqyhmx-nodejs-slim-9.11.1
shrinking /nix/store/5hi07gzcg78yl7k30nhsg3szddzqyhmx-nodejs-slim-9.11.1/bin/node
gzipping man pages under /nix/store/5hi07gzcg78yl7k30nhsg3szddzqyhmx-nodejs-slim-9.11.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5hi07gzcg78yl7k30nhsg3szddzqyhmx-nodejs-slim-9.11.1/bin
patching script interpreter paths in /nix/store/5hi07gzcg78yl7k30nhsg3szddzqyhmx-nodejs-slim-9.11.1
checking for references to /build in /nix/store/5hi07gzcg78yl7k30nhsg3szddzqyhmx-nodejs-slim-9.11.1...
/nix/store/5hi07gzcg78yl7k30nhsg3szddzqyhmx-nodejs-slim-9.11.1
```
