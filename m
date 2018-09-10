From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: 5.6 -> 5.6.1
Date: Mon, 10 Sep 2018 21:04:26 +0000
Message-ID: <46499.c420060478@nixpkgs.nixlore.dev>
In-Reply-To: <46499@nixpkgs.nixlore.dev>
References: <46499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46499#issuecomment-420060478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46499&attempt_id=e5bd1185-1c5e-4ec5-8868-4e05eee19a1d)

Attempted: zsh

Partial log (click to expand)
```
shrinking /nix/store/39r829ynjmpfgawv0sr5adfiafmyx12v-zsh-5.6.1/lib/zsh/5.6.1/zsh/rlimits.so
shrinking /nix/store/39r829ynjmpfgawv0sr5adfiafmyx12v-zsh-5.6.1/bin/zsh
shrinking /nix/store/39r829ynjmpfgawv0sr5adfiafmyx12v-zsh-5.6.1/bin/zsh-5.6.1
gzipping man pages under /nix/store/39r829ynjmpfgawv0sr5adfiafmyx12v-zsh-5.6.1/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/39r829ynjmpfgawv0sr5adfiafmyx12v-zsh-5.6.1/lib  /nix/store/39r829ynjmpfgawv0sr5adfiafmyx12v-zsh-5.6.1/bin
patching script interpreter paths in /nix/store/39r829ynjmpfgawv0sr5adfiafmyx12v-zsh-5.6.1
/nix/store/39r829ynjmpfgawv0sr5adfiafmyx12v-zsh-5.6.1/share/zsh/5.6.1/functions/harden: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/39r829ynjmpfgawv0sr5adfiafmyx12v-zsh-5.6.1...
/nix/store/39r829ynjmpfgawv0sr5adfiafmyx12v-zsh-5.6.1
```
