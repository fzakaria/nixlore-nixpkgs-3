From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openal: 1.19.0 -> 1.19.1
Date: Mon, 22 Oct 2018 23:13:40 +0000
Message-ID: <48808.c432023968@nixpkgs.nixlore.dev>
In-Reply-To: <48808@nixpkgs.nixlore.dev>
References: <48808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48808#issuecomment-432023968
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48808&attempt_id=a532fa88-3687-43ab-8dbe-5dcd51c26f8c)

Attempted: love

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6bbhk27mdbhvinh05j53ys9s12h7sdjm-love-0.10.2
shrinking /nix/store/6bbhk27mdbhvinh05j53ys9s12h7sdjm-love-0.10.2/bin/love
shrinking /nix/store/6bbhk27mdbhvinh05j53ys9s12h7sdjm-love-0.10.2/lib/liblove.so.0.0.0
gzipping man pages under /nix/store/6bbhk27mdbhvinh05j53ys9s12h7sdjm-love-0.10.2/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6bbhk27mdbhvinh05j53ys9s12h7sdjm-love-0.10.2/lib  /nix/store/6bbhk27mdbhvinh05j53ys9s12h7sdjm-love-0.10.2/bin
patching script interpreter paths in /nix/store/6bbhk27mdbhvinh05j53ys9s12h7sdjm-love-0.10.2
checking for references to /build in /nix/store/6bbhk27mdbhvinh05j53ys9s12h7sdjm-love-0.10.2...
/nix/store/6bbhk27mdbhvinh05j53ys9s12h7sdjm-love-0.10.2
```
