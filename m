From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: 4.1.1 -> 4.1.2
Date: Sat, 31 Mar 2018 04:42:45 +0000
Message-ID: <38169.c377665689@nixpkgs.nixlore.dev>
In-Reply-To: <38169@nixpkgs.nixlore.dev>
References: <38169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38169#issuecomment-377665689
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38169&attempt_id=09915116-5c6b-403c-9663-8f3f7810b181)

Attempted: pdns-recursor

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/swr2vca7brmpwrkznzy523ix6543dydq-pdns-recursor-4.1.2
shrinking /nix/store/swr2vca7brmpwrkznzy523ix6543dydq-pdns-recursor-4.1.2/sbin/pdns_recursor
shrinking /nix/store/swr2vca7brmpwrkznzy523ix6543dydq-pdns-recursor-4.1.2/bin/rec_control
gzipping man pages under /nix/store/swr2vca7brmpwrkznzy523ix6543dydq-pdns-recursor-4.1.2/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/swr2vca7brmpwrkznzy523ix6543dydq-pdns-recursor-4.1.2/bin  /nix/store/swr2vca7brmpwrkznzy523ix6543dydq-pdns-recursor-4.1.2/sbin
patching script interpreter paths in /nix/store/swr2vca7brmpwrkznzy523ix6543dydq-pdns-recursor-4.1.2
checking for references to /build in /nix/store/swr2vca7brmpwrkznzy523ix6543dydq-pdns-recursor-4.1.2...
moving /nix/store/swr2vca7brmpwrkznzy523ix6543dydq-pdns-recursor-4.1.2/sbin/* to /nix/store/swr2vca7brmpwrkznzy523ix6543dydq-pdns-recursor-4.1.2/bin
/nix/store/swr2vca7brmpwrkznzy523ix6543dydq-pdns-recursor-4.1.2
```
