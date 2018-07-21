From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pari: 2.9.5 -> 2.11.0
Date: Sat, 21 Jul 2018 21:20:04 +0000
Message-ID: <43924.c406824199@nixpkgs.nixlore.dev>
In-Reply-To: <43924@nixpkgs.nixlore.dev>
References: <43924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43924#issuecomment-406824199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43924&attempt_id=89833f8f-8e5a-4414-92e5-faace8a160fc)

Attempted: pari

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/k67w2c8as01pk4vnvjb1ki0dck0ikw8s-pari-2.11.0
shrinking /nix/store/k67w2c8as01pk4vnvjb1ki0dck0ikw8s-pari-2.11.0/bin/gp-2.11
shrinking /nix/store/k67w2c8as01pk4vnvjb1ki0dck0ikw8s-pari-2.11.0/lib/libpari-gmp-tls.so.2.11.0
gzipping man pages under /nix/store/k67w2c8as01pk4vnvjb1ki0dck0ikw8s-pari-2.11.0/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k67w2c8as01pk4vnvjb1ki0dck0ikw8s-pari-2.11.0/lib  /nix/store/k67w2c8as01pk4vnvjb1ki0dck0ikw8s-pari-2.11.0/bin
patching script interpreter paths in /nix/store/k67w2c8as01pk4vnvjb1ki0dck0ikw8s-pari-2.11.0
/nix/store/k67w2c8as01pk4vnvjb1ki0dck0ikw8s-pari-2.11.0/share/pari/misc/gpflog: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/k67w2c8as01pk4vnvjb1ki0dck0ikw8s-pari-2.11.0/share/pari/misc/xgp: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/k67w2c8as01pk4vnvjb1ki0dck0ikw8s-pari-2.11.0...
```
