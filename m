From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] offlineimap: 7.1.5 -> 7.2.0
Date: Tue, 10 Apr 2018 22:04:07 +0000
Message-ID: <38703.c380262353@nixpkgs.nixlore.dev>
In-Reply-To: <38703@nixpkgs.nixlore.dev>
References: <38703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38703#issuecomment-380262353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38703&attempt_id=b308f4fd-4699-4536-b787-8c638bdd4db5)

Attempted: offlineimap

Partial log (click to expand)
```
make: Leaving directory '/build/source/docs'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/85g63zl6frjhx80yr1gjfdnkqf430sg3-offlineimap-7.2.0
gzipping man pages under /nix/store/85g63zl6frjhx80yr1gjfdnkqf430sg3-offlineimap-7.2.0/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/85g63zl6frjhx80yr1gjfdnkqf430sg3-offlineimap-7.2.0/lib  /nix/store/85g63zl6frjhx80yr1gjfdnkqf430sg3-offlineimap-7.2.0/bin
patching script interpreter paths in /nix/store/85g63zl6frjhx80yr1gjfdnkqf430sg3-offlineimap-7.2.0
checking for references to /build in /nix/store/85g63zl6frjhx80yr1gjfdnkqf430sg3-offlineimap-7.2.0...
wrapping `/nix/store/85g63zl6frjhx80yr1gjfdnkqf430sg3-offlineimap-7.2.0/bin/offlineimap'...
/nix/store/85g63zl6frjhx80yr1gjfdnkqf430sg3-offlineimap-7.2.0
```
