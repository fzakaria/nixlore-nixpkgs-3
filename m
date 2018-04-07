From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.14 -> 1.14.1
Date: Sat, 07 Apr 2018 17:52:23 +0000
Message-ID: <38563.c379487362@nixpkgs.nixlore.dev>
In-Reply-To: <38563@nixpkgs.nixlore.dev>
References: <38563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38563#issuecomment-379487362
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38563&attempt_id=e28f7119-44dd-4aef-b281-54514daff713)

Attempted: gdbm

Partial log (click to expand)
```
shrinking /nix/store/rxca8g769fj1zydp1673w0v09605a5ak-gdbm-1.14.1/bin/gdbm_load
shrinking /nix/store/rxca8g769fj1zydp1673w0v09605a5ak-gdbm-1.14.1/bin/gdbmtool
shrinking /nix/store/rxca8g769fj1zydp1673w0v09605a5ak-gdbm-1.14.1/bin/gdbm_dump
shrinking /nix/store/rxca8g769fj1zydp1673w0v09605a5ak-gdbm-1.14.1/lib/libgdbm_compat.so.4.0.0
shrinking /nix/store/rxca8g769fj1zydp1673w0v09605a5ak-gdbm-1.14.1/lib/libgdbm.so.5.0.0
gzipping man pages under /nix/store/rxca8g769fj1zydp1673w0v09605a5ak-gdbm-1.14.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rxca8g769fj1zydp1673w0v09605a5ak-gdbm-1.14.1/lib  /nix/store/rxca8g769fj1zydp1673w0v09605a5ak-gdbm-1.14.1/bin
patching script interpreter paths in /nix/store/rxca8g769fj1zydp1673w0v09605a5ak-gdbm-1.14.1
checking for references to /tmp/nix-build-gdbm-1.14.1.drv-0 in /nix/store/rxca8g769fj1zydp1673w0v09605a5ak-gdbm-1.14.1...
```
