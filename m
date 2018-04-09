From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: 5.4.2 -> 5.5
Date: Mon, 09 Apr 2018 15:51:08 +0000
Message-ID: <38652.c379800183@nixpkgs.nixlore.dev>
In-Reply-To: <38652@nixpkgs.nixlore.dev>
References: <38652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38652#issuecomment-379800183
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38652&attempt_id=2cbf3a1f-1afd-4d16-8097-08e20713b814)

Attempted: zsh

Partial log (click to expand)
```
shrinking /nix/store/49lpizw250qhj5yrxr4kkc48z2mfk4n3-zsh-5.5/lib/zsh/5.5/zsh/rlimits.so
shrinking /nix/store/49lpizw250qhj5yrxr4kkc48z2mfk4n3-zsh-5.5/bin/zsh
shrinking /nix/store/49lpizw250qhj5yrxr4kkc48z2mfk4n3-zsh-5.5/bin/zsh-5.5
gzipping man pages under /nix/store/49lpizw250qhj5yrxr4kkc48z2mfk4n3-zsh-5.5/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/49lpizw250qhj5yrxr4kkc48z2mfk4n3-zsh-5.5/lib  /nix/store/49lpizw250qhj5yrxr4kkc48z2mfk4n3-zsh-5.5/bin
patching script interpreter paths in /nix/store/49lpizw250qhj5yrxr4kkc48z2mfk4n3-zsh-5.5
/nix/store/49lpizw250qhj5yrxr4kkc48z2mfk4n3-zsh-5.5/share/zsh/5.5/functions/harden: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/49lpizw250qhj5yrxr4kkc48z2mfk4n3-zsh-5.5...
/nix/store/49lpizw250qhj5yrxr4kkc48z2mfk4n3-zsh-5.5
```
