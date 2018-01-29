From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: 4.0.8 -> 4.1.1
Date: Mon, 29 Jan 2018 00:19:10 +0000
Message-ID: <34367.r92072240@nixpkgs.nixlore.dev>
In-Reply-To: <34367@nixpkgs.nixlore.dev>
References: <34367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34367#pullrequestreview-92072240
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34367)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/w20pdgff8067h3vrgy2d6y62wp211rs9-pdns-recursor-4.1.1
shrinking /nix/store/w20pdgff8067h3vrgy2d6y62wp211rs9-pdns-recursor-4.1.1/bin/rec_control
shrinking /nix/store/w20pdgff8067h3vrgy2d6y62wp211rs9-pdns-recursor-4.1.1/sbin/pdns_recursor
gzipping man pages under /nix/store/w20pdgff8067h3vrgy2d6y62wp211rs9-pdns-recursor-4.1.1/share/man/
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/w20pdgff8067h3vrgy2d6y62wp211rs9-pdns-recursor-4.1.1/bin  /nix/store/w20pdgff8067h3vrgy2d6y62wp211rs9-pdns-recursor-4.1.1/sbin 
patching script interpreter paths in /nix/store/w20pdgff8067h3vrgy2d6y62wp211rs9-pdns-recursor-4.1.1
checking for references to /tmp/nix-build-pdns-recursor-4.1.1.drv-0 in /nix/store/w20pdgff8067h3vrgy2d6y62wp211rs9-pdns-recursor-4.1.1...
moving /nix/store/w20pdgff8067h3vrgy2d6y62wp211rs9-pdns-recursor-4.1.1/sbin/* to /nix/store/w20pdgff8067h3vrgy2d6y62wp211rs9-pdns-recursor-4.1.1/bin
/nix/store/w20pdgff8067h3vrgy2d6y62wp211rs9-pdns-recursor-4.1.1
```
