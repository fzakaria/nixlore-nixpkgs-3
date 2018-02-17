From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flock: init at 0.2.3
Date: Sat, 17 Feb 2018 15:27:31 +0000
Message-ID: <35074.c366448460@nixpkgs.nixlore.dev>
In-Reply-To: <35074@nixpkgs.nixlore.dev>
References: <35074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35074#issuecomment-366448460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35074&attempt_id=877dd9cf-213d-4168-8127-d6c8e6bcabea)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/02xq0xgig0gvn4xnm47c527g7yn3kmpb-flock-0.2.3
shrinking /nix/store/02xq0xgig0gvn4xnm47c527g7yn3kmpb-flock-0.2.3/bin/flock
gzipping man pages under /nix/store/02xq0xgig0gvn4xnm47c527g7yn3kmpb-flock-0.2.3/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/02xq0xgig0gvn4xnm47c527g7yn3kmpb-flock-0.2.3/bin
patching script interpreter paths in /nix/store/02xq0xgig0gvn4xnm47c527g7yn3kmpb-flock-0.2.3
checking for references to /build in /nix/store/02xq0xgig0gvn4xnm47c527g7yn3kmpb-flock-0.2.3...
/nix/store/02xq0xgig0gvn4xnm47c527g7yn3kmpb-flock-0.2.3
```
