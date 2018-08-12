From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coreutils: use openssl for faster *sum tools
Date: Sun, 12 Aug 2018 17:39:46 +0000
Message-ID: <44937.c412359229@nixpkgs.nixlore.dev>
In-Reply-To: <44937@nixpkgs.nixlore.dev>
References: <44937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44937#issuecomment-412359229
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44937&attempt_id=08065443-905f-4155-a565-81efbffe763f)

Attempted: coreutils

Partial log (click to expand)
```
shrinking /nix/store/7y8z3wk5pp13ww1amp4vi1n3l8spk1br-coreutils-8.29/libexec/coreutils/libstdbuf.so
shrinking /nix/store/7y8z3wk5pp13ww1amp4vi1n3l8spk1br-coreutils-8.29/bin/coreutils
gzipping man pages under /nix/store/7y8z3wk5pp13ww1amp4vi1n3l8spk1br-coreutils-8.29/share/man/
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/7y8z3wk5pp13ww1amp4vi1n3l8spk1br-coreutils-8.29/libexec  /nix/store/7y8z3wk5pp13ww1amp4vi1n3l8spk1br-coreutils-8.29/bin
checking for references to /build in /nix/store/7y8z3wk5pp13ww1amp4vi1n3l8spk1br-coreutils-8.29...
shrinking RPATHs of ELF executables and libraries in /nix/store/c2z3r13als8vwmsri5qllnragbiayg3m-coreutils-8.29-info
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/c2z3r13als8vwmsri5qllnragbiayg3m-coreutils-8.29-info...
/nix/store/7y8z3wk5pp13ww1amp4vi1n3l8spk1br-coreutils-8.29
```
