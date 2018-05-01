From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gron: 0.5.1 -> 0.5.2
Date: Tue, 01 May 2018 09:38:40 +0000
Message-ID: <39803.c385635040@nixpkgs.nixlore.dev>
In-Reply-To: <39803@nixpkgs.nixlore.dev>
References: <39803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39803#issuecomment-385635040
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39803&attempt_id=448e5804-53e1-4a20-a486-0675f988645e)

Attempted: gron

Partial log (click to expand)
```
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/r603xxwq097i2nzwrvjzysn19a05l16s-gron-0.5.2
/nix/store/r603xxwq097i2nzwrvjzysn19a05l16s-gron-0.5.2/share/go/src/github.com/tomnomnom/gron/script/example: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/r603xxwq097i2nzwrvjzysn19a05l16s-gron-0.5.2/share/go/src/github.com/tomnomnom/gron/script/lint: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/r603xxwq097i2nzwrvjzysn19a05l16s-gron-0.5.2/share/go/src/github.com/tomnomnom/gron/script/precommit: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/r603xxwq097i2nzwrvjzysn19a05l16s-gron-0.5.2/share/go/src/github.com/tomnomnom/gron/script/profile: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/r603xxwq097i2nzwrvjzysn19a05l16s-gron-0.5.2/share/go/src/github.com/tomnomnom/gron/script/release: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/r603xxwq097i2nzwrvjzysn19a05l16s-gron-0.5.2/share/go/src/github.com/tomnomnom/gron/script/test: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/r603xxwq097i2nzwrvjzysn19a05l16s-gron-0.5.2...
/nix/store/fs6ny702dn66v1hkziwfqx905bc84cdr-gron-0.5.2-bin
```
