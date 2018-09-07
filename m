From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: 2.3.12 -> 2.3.13
Date: Fri, 07 Sep 2018 14:31:27 +0000
Message-ID: <46308.c419457953@nixpkgs.nixlore.dev>
In-Reply-To: <46308@nixpkgs.nixlore.dev>
References: <46308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46308#issuecomment-419457953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46308&attempt_id=42f8b29b-2f11-4afe-b092-09e92d921715)

Attempted: bear

Partial log (click to expand)
```
-- Installing: /nix/store/1m3bck4vjhwj0xfzv6ckz0iqdwp1nrax-bear-2.3.13/lib/bear/libear.dylib
-- Installing: /nix/store/1m3bck4vjhwj0xfzv6ckz0iqdwp1nrax-bear-2.3.13/bin/bear
-- Installing: /nix/store/1m3bck4vjhwj0xfzv6ckz0iqdwp1nrax-bear-2.3.13/share/man/man1/bear.1
post-installation fixup
gzipping man pages under /nix/store/1m3bck4vjhwj0xfzv6ckz0iqdwp1nrax-bear-2.3.13/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1m3bck4vjhwj0xfzv6ckz0iqdwp1nrax-bear-2.3.13/lib  /nix/store/1m3bck4vjhwj0xfzv6ckz0iqdwp1nrax-bear-2.3.13/bin
patching script interpreter paths in /nix/store/1m3bck4vjhwj0xfzv6ckz0iqdwp1nrax-bear-2.3.13
/nix/store/1m3bck4vjhwj0xfzv6ckz0iqdwp1nrax-bear-2.3.13/bin/bear: interpreter directive changed from "/usr/bin/env python" to "/nix/store/s9mj8zzg7b0zj7s0k4rx3hdsiayr3ckn-python-2.7.15/bin/python"
/nix/store/1m3bck4vjhwj0xfzv6ckz0iqdwp1nrax-bear-2.3.13
```
