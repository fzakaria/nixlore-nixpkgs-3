From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaposix: 33.4.0 -> 34.0.4, add dependencies
Date: Fri, 09 Mar 2018 10:49:17 +0000
Message-ID: <35581.c371779564@nixpkgs.nixlore.dev>
In-Reply-To: <35581@nixpkgs.nixlore.dev>
References: <35581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35581#issuecomment-371779564
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35581&attempt_id=d6602b4c-89c0-4e8f-90c0-f658a151430f)

Partial log (click to expand)
```
shrinking /nix/store/1l4vhn1ac44mn4whgn3nfknd6ijxkc14-lua5.2-posix-34.0.4/lib/lua/5.2/posix/stdio.so
shrinking /nix/store/1l4vhn1ac44mn4whgn3nfknd6ijxkc14-lua5.2-posix-34.0.4/lib/lua/5.2/posix/fcntl.so
shrinking /nix/store/1l4vhn1ac44mn4whgn3nfknd6ijxkc14-lua5.2-posix-34.0.4/lib/lua/5.2/posix/pwd.so
shrinking /nix/store/1l4vhn1ac44mn4whgn3nfknd6ijxkc14-lua5.2-posix-34.0.4/lib/lua/5.2/posix/dirent.so
shrinking /nix/store/1l4vhn1ac44mn4whgn3nfknd6ijxkc14-lua5.2-posix-34.0.4/lib/lua/5.2/posix/grp.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1l4vhn1ac44mn4whgn3nfknd6ijxkc14-lua5.2-posix-34.0.4/lib 
patching script interpreter paths in /nix/store/1l4vhn1ac44mn4whgn3nfknd6ijxkc14-lua5.2-posix-34.0.4
checking for references to /tmp/nix-build-lua5.2-posix-34.0.4.drv-0 in /nix/store/1l4vhn1ac44mn4whgn3nfknd6ijxkc14-lua5.2-posix-34.0.4...
/nix/store/1l4vhn1ac44mn4whgn3nfknd6ijxkc14-lua5.2-posix-34.0.4
```
