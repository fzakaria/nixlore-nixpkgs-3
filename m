From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: 5.5.1 -> 5.6
Date: Tue, 04 Sep 2018 18:38:38 +0000
Message-ID: <46052.c418474256@nixpkgs.nixlore.dev>
In-Reply-To: <46052@nixpkgs.nixlore.dev>
References: <46052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46052#issuecomment-418474256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46052&attempt_id=2f367642-79fe-409d-a0e3-9625b6ba540f)

Attempted: zsh

Partial log (click to expand)
```
shrinking /nix/store/hq9zyzydfmsz2zrjvg3jfjrsajv1rp9z-zsh-5.6/lib/zsh/5.6/zsh/rlimits.so
shrinking /nix/store/hq9zyzydfmsz2zrjvg3jfjrsajv1rp9z-zsh-5.6/bin/zsh
shrinking /nix/store/hq9zyzydfmsz2zrjvg3jfjrsajv1rp9z-zsh-5.6/bin/zsh-5.6
gzipping man pages under /nix/store/hq9zyzydfmsz2zrjvg3jfjrsajv1rp9z-zsh-5.6/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hq9zyzydfmsz2zrjvg3jfjrsajv1rp9z-zsh-5.6/lib  /nix/store/hq9zyzydfmsz2zrjvg3jfjrsajv1rp9z-zsh-5.6/bin
patching script interpreter paths in /nix/store/hq9zyzydfmsz2zrjvg3jfjrsajv1rp9z-zsh-5.6
/nix/store/hq9zyzydfmsz2zrjvg3jfjrsajv1rp9z-zsh-5.6/share/zsh/5.6/functions/harden: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/hq9zyzydfmsz2zrjvg3jfjrsajv1rp9z-zsh-5.6...
/nix/store/hq9zyzydfmsz2zrjvg3jfjrsajv1rp9z-zsh-5.6
```
