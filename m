From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: build and install macOS App Bundle
Date: Tue, 17 Jul 2018 13:01:10 +0000
Message-ID: <43612.c405573364@nixpkgs.nixlore.dev>
In-Reply-To: <43612@nixpkgs.nixlore.dev>
References: <43612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43612#issuecomment-405573364
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43612&attempt_id=6e6f1868-503a-4e0b-9969-04b74f04b31b)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cn8rpc219gfsbm8r9zi6nfawy20wpqz9-mpv-0.28.2
shrinking /nix/store/cn8rpc219gfsbm8r9zi6nfawy20wpqz9-mpv-0.28.2/bin/.mpv-wrapped
shrinking /nix/store/cn8rpc219gfsbm8r9zi6nfawy20wpqz9-mpv-0.28.2/lib/libmpv.so.1.26.0
gzipping man pages under /nix/store/cn8rpc219gfsbm8r9zi6nfawy20wpqz9-mpv-0.28.2/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cn8rpc219gfsbm8r9zi6nfawy20wpqz9-mpv-0.28.2/lib  /nix/store/cn8rpc219gfsbm8r9zi6nfawy20wpqz9-mpv-0.28.2/bin
patching script interpreter paths in /nix/store/cn8rpc219gfsbm8r9zi6nfawy20wpqz9-mpv-0.28.2
checking for references to /build in /nix/store/cn8rpc219gfsbm8r9zi6nfawy20wpqz9-mpv-0.28.2...
/nix/store/cn8rpc219gfsbm8r9zi6nfawy20wpqz9-mpv-0.28.2
```
