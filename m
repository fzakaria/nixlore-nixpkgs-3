From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.3.0 -> 2.3.1
Date: Sat, 17 Mar 2018 01:54:59 +0000
Message-ID: <37205.c373885944@nixpkgs.nixlore.dev>
In-Reply-To: <37205@nixpkgs.nixlore.dev>
References: <37205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37205#issuecomment-373885944
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37205&attempt_id=bc2a8919-bc45-406c-9800-48c9c7d43a4c)

Attempted: keepassxc

Partial log (click to expand)
```
shrinking /nix/store/q87wl52sicp88w63rlcb5wzy7c8gajb1-keepassxc-2.3.1/bin/keepassxc-cli
shrinking /nix/store/q87wl52sicp88w63rlcb5wzy7c8gajb1-keepassxc-2.3.1/bin/keepassxc
shrinking /nix/store/q87wl52sicp88w63rlcb5wzy7c8gajb1-keepassxc-2.3.1/lib/keepassxc/libkeepassx-autotype-xcb.so
gzipping man pages under /nix/store/q87wl52sicp88w63rlcb5wzy7c8gajb1-keepassxc-2.3.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/q87wl52sicp88w63rlcb5wzy7c8gajb1-keepassxc-2.3.1/lib  /nix/store/q87wl52sicp88w63rlcb5wzy7c8gajb1-keepassxc-2.3.1/bin 
patching script interpreter paths in /nix/store/q87wl52sicp88w63rlcb5wzy7c8gajb1-keepassxc-2.3.1
checking for references to /tmp/nix-build-keepassxc-2.3.1.drv-0 in /nix/store/q87wl52sicp88w63rlcb5wzy7c8gajb1-keepassxc-2.3.1...
postPatchMkspecs
postPatchMkspecs
```
