From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskell: init at 1.3.2
Date: Thu, 04 Oct 2018 13:26:01 +0000
Message-ID: <47866.c427017634@nixpkgs.nixlore.dev>
In-Reply-To: <47866@nixpkgs.nixlore.dev>
References: <47866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47866#issuecomment-427017634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47866&attempt_id=f43e27ad-d2c3-4fa1-ad8a-e1be3fb6a588)

Attempted: taskell

Partial log (click to expand)
```
shrinking /nix/store/lvg1czavyyl8s7z93wdgzx1gkhybg3c5-taskell-1.3.2/bin/taskell
shrinking /nix/store/lvg1czavyyl8s7z93wdgzx1gkhybg3c5-taskell-1.3.2/lib/ghc-8.4.3/x86_64-linux-ghc-8.4.3/taskell-1.3.2.0-DNYXVOnbWbz6VjqBBCBa3Y/HStaskell-1.3.2.0-DNYXVOnbWbz6VjqBBCBa3Y.o
wrong ELF type
shrinking /nix/store/lvg1czavyyl8s7z93wdgzx1gkhybg3c5-taskell-1.3.2/lib/ghc-8.4.3/x86_64-linux-ghc-8.4.3/libHStaskell-1.3.2.0-DNYXVOnbWbz6VjqBBCBa3Y-ghc8.4.3.so
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lvg1czavyyl8s7z93wdgzx1gkhybg3c5-taskell-1.3.2/lib  /nix/store/lvg1czavyyl8s7z93wdgzx1gkhybg3c5-taskell-1.3.2/bin
patching script interpreter paths in /nix/store/lvg1czavyyl8s7z93wdgzx1gkhybg3c5-taskell-1.3.2
checking for references to /build in /nix/store/lvg1czavyyl8s7z93wdgzx1gkhybg3c5-taskell-1.3.2...
wrong ELF type
/nix/store/lvg1czavyyl8s7z93wdgzx1gkhybg3c5-taskell-1.3.2
```
