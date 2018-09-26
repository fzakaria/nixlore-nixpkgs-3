From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.1.1 -> 8.2, rework debug-info-from-env
Date: Wed, 26 Sep 2018 23:53:18 +0000
Message-ID: <46229.c424907625@nixpkgs.nixlore.dev>
In-Reply-To: <46229@nixpkgs.nixlore.dev>
References: <46229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46229#issuecomment-424907625
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46229&attempt_id=a55413cc-7c4a-44ec-a894-0a49221b885c)

Attempted: gdb

Partial log (click to expand)
```
shrinking /nix/store/606vc1xq330hs334q7y46if4fc27vcx7-gdb-8.2/bin/gdb
shrinking /nix/store/606vc1xq330hs334q7y46if4fc27vcx7-gdb-8.2/bin/run
gzipping man pages under /nix/store/606vc1xq330hs334q7y46if4fc27vcx7-gdb-8.2/share/man/
strip is /nix/store/qawdf6chgqz2cfrysjn5r4kdvhq7s4nx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/606vc1xq330hs334q7y46if4fc27vcx7-gdb-8.2/lib  /nix/store/606vc1xq330hs334q7y46if4fc27vcx7-gdb-8.2/bin
patching script interpreter paths in /nix/store/606vc1xq330hs334q7y46if4fc27vcx7-gdb-8.2
/nix/store/606vc1xq330hs334q7y46if4fc27vcx7-gdb-8.2/bin/gdb-add-index: interpreter directive changed from " /bin/sh" to "/nix/store/jwdhdf9lfccyiksdk95rmyiqxcmfpm98-bash-4.4-p23/bin/sh"
/nix/store/606vc1xq330hs334q7y46if4fc27vcx7-gdb-8.2/bin/gcore: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/jwdhdf9lfccyiksdk95rmyiqxcmfpm98-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/606vc1xq330hs334q7y46if4fc27vcx7-gdb-8.2...
/nix/store/606vc1xq330hs334q7y46if4fc27vcx7-gdb-8.2
```
