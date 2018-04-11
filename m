From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librime: 1.3.0 -> 1.3.1
Date: Wed, 11 Apr 2018 01:30:05 +0000
Message-ID: <38713.c380297485@nixpkgs.nixlore.dev>
In-Reply-To: <38713@nixpkgs.nixlore.dev>
References: <38713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38713#issuecomment-380297485
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38713&attempt_id=78518f38-bdb6-4977-96fa-f5b5e54c1973)

Attempted: librime

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xpam0vd7m94cd2v53szc6y270l3qsp1n-librime-1.3.1
shrinking /nix/store/xpam0vd7m94cd2v53szc6y270l3qsp1n-librime-1.3.1/lib/librime.so.1.3.1
shrinking /nix/store/xpam0vd7m94cd2v53szc6y270l3qsp1n-librime-1.3.1/bin/rime_dict_manager
shrinking /nix/store/xpam0vd7m94cd2v53szc6y270l3qsp1n-librime-1.3.1/bin/rime_deployer
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xpam0vd7m94cd2v53szc6y270l3qsp1n-librime-1.3.1/lib  /nix/store/xpam0vd7m94cd2v53szc6y270l3qsp1n-librime-1.3.1/bin
patching script interpreter paths in /nix/store/xpam0vd7m94cd2v53szc6y270l3qsp1n-librime-1.3.1
checking for references to /build in /nix/store/xpam0vd7m94cd2v53szc6y270l3qsp1n-librime-1.3.1...
/nix/store/xpam0vd7m94cd2v53szc6y270l3qsp1n-librime-1.3.1
```
