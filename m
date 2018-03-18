From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datamash: 1.2 -> 1.3
Date: Sun, 18 Mar 2018 02:42:39 +0000
Message-ID: <37278.c373968568@nixpkgs.nixlore.dev>
In-Reply-To: <37278@nixpkgs.nixlore.dev>
References: <37278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37278#issuecomment-373968568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37278&attempt_id=63041e3d-8f2a-4f58-96ae-71bf4ca976d1)

Attempted: datamash

Partial log (click to expand)
```
make[1]: Leaving directory '/build/datamash-1.3'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/chqcg1al11i9hbk156k4dsn8rnigwiap-datamash-1.3
shrinking /nix/store/chqcg1al11i9hbk156k4dsn8rnigwiap-datamash-1.3/bin/datamash
gzipping man pages under /nix/store/chqcg1al11i9hbk156k4dsn8rnigwiap-datamash-1.3/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/chqcg1al11i9hbk156k4dsn8rnigwiap-datamash-1.3/bin
patching script interpreter paths in /nix/store/chqcg1al11i9hbk156k4dsn8rnigwiap-datamash-1.3
checking for references to /build in /nix/store/chqcg1al11i9hbk156k4dsn8rnigwiap-datamash-1.3...
/nix/store/chqcg1al11i9hbk156k4dsn8rnigwiap-datamash-1.3
```
