From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atari800: 3.1.0 -> 4.0.0
Date: Tue, 20 Nov 2018 02:30:22 +0000
Message-ID: <50816.c440114900@nixpkgs.nixlore.dev>
In-Reply-To: <50816@nixpkgs.nixlore.dev>
References: <50816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50816#issuecomment-440114900
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50816&attempt_id=c879dcb9-a1ac-4ab4-8766-1a238a6a90e2)

Attempted: atari800

Partial log (click to expand)
```
/nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c -m 644 ../DOC/NEWS    /nix/store/b9l8dxa40zkgjwyyrdw8430adqxxb2s6-atari800-4.0.0/share/doc/atari800/NEWS
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b9l8dxa40zkgjwyyrdw8430adqxxb2s6-atari800-4.0.0
shrinking /nix/store/b9l8dxa40zkgjwyyrdw8430adqxxb2s6-atari800-4.0.0/bin/atari800
gzipping man pages under /nix/store/b9l8dxa40zkgjwyyrdw8430adqxxb2s6-atari800-4.0.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b9l8dxa40zkgjwyyrdw8430adqxxb2s6-atari800-4.0.0/bin
patching script interpreter paths in /nix/store/b9l8dxa40zkgjwyyrdw8430adqxxb2s6-atari800-4.0.0
checking for references to /build in /nix/store/b9l8dxa40zkgjwyyrdw8430adqxxb2s6-atari800-4.0.0...
/nix/store/b9l8dxa40zkgjwyyrdw8430adqxxb2s6-atari800-4.0.0
```
