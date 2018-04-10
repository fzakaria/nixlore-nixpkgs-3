From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass: Install shell completion scripts
Date: Tue, 10 Apr 2018 10:32:36 +0000
Message-ID: <38678.c380052782@nixpkgs.nixlore.dev>
In-Reply-To: <38678@nixpkgs.nixlore.dev>
References: <38678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38678#issuecomment-380052782
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38678&attempt_id=8ea39a1c-de6e-4682-ab64-613dd3eff58f)

Attempted: gopass

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/3qrbw0864fkw92s56r5c6j5wkgl87kdj-gopass-1.6.11-bin
checking for references to /build in /nix/store/3qrbw0864fkw92s56r5c6j5wkgl87kdj-gopass-1.6.11-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/2ajlm5mh39bvis2fiq3wmz27545j9rs2-gopass-1.6.11
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/2ajlm5mh39bvis2fiq3wmz27545j9rs2-gopass-1.6.11
/nix/store/2ajlm5mh39bvis2fiq3wmz27545j9rs2-gopass-1.6.11/share/go/src/github.com/justwatchcom/gopass/vendor/github.com/gdamore/tcell/terminfo/mkdatabase.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/2ajlm5mh39bvis2fiq3wmz27545j9rs2-gopass-1.6.11/share/go/src/github.com/justwatchcom/gopass/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/2ajlm5mh39bvis2fiq3wmz27545j9rs2-gopass-1.6.11/share/go/src/github.com/justwatchcom/gopass/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/2ajlm5mh39bvis2fiq3wmz27545j9rs2-gopass-1.6.11...
/nix/store/3qrbw0864fkw92s56r5c6j5wkgl87kdj-gopass-1.6.11-bin
```
