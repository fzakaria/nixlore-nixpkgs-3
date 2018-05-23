From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radare2: 2.5.0 -> 2.6.0
Date: Wed, 23 May 2018 11:00:02 +0000
Message-ID: <40977.c391306828@nixpkgs.nixlore.dev>
In-Reply-To: <40977@nixpkgs.nixlore.dev>
References: <40977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40977#issuecomment-391306828
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40977&attempt_id=8bfc1c06-a744-4767-b1d8-fded55325fc9)

Attempted: radare2

Partial log (click to expand)
```
shrinking /nix/store/647cjw7qivh6c964961lwac2mkbr5l6n-radare2-2.6.0/lib/libr_socket.so.2.6.0
shrinking /nix/store/647cjw7qivh6c964961lwac2mkbr5l6n-radare2-2.6.0/lib/libr_hash.so.2.6.0
shrinking /nix/store/647cjw7qivh6c964961lwac2mkbr5l6n-radare2-2.6.0/lib/libr_debug.so.2.6.0
shrinking /nix/store/647cjw7qivh6c964961lwac2mkbr5l6n-radare2-2.6.0/lib/libr_bin.so.2.6.0
shrinking /nix/store/647cjw7qivh6c964961lwac2mkbr5l6n-radare2-2.6.0/lib/libr_fs.so.2.6.0
gzipping man pages under /nix/store/647cjw7qivh6c964961lwac2mkbr5l6n-radare2-2.6.0/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/647cjw7qivh6c964961lwac2mkbr5l6n-radare2-2.6.0/lib  /nix/store/647cjw7qivh6c964961lwac2mkbr5l6n-radare2-2.6.0/bin
patching script interpreter paths in /nix/store/647cjw7qivh6c964961lwac2mkbr5l6n-radare2-2.6.0
checking for references to /build in /nix/store/647cjw7qivh6c964961lwac2mkbr5l6n-radare2-2.6.0...
```
