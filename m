From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Modular setup hooks
Date: Mon, 07 May 2018 20:08:53 +0000
Message-ID: <40139.c387188197@nixpkgs.nixlore.dev>
In-Reply-To: <40139@nixpkgs.nixlore.dev>
References: <40139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40139#issuecomment-387188197
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40139&attempt_id=0941b871-a808-462f-8e5c-3bd16118e3a8)

Attempted: stdenv

Partial log (click to expand)
```
shrinking /nix/store/f07sgxxhq5ysc92gy0yd48ibv276fick-findutils-4.6.0/libexec/code
shrinking /nix/store/f07sgxxhq5ysc92gy0yd48ibv276fick-findutils-4.6.0/libexec/bigram
gzipping man pages under /nix/store/f07sgxxhq5ysc92gy0yd48ibv276fick-findutils-4.6.0/share/man/
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/f07sgxxhq5ysc92gy0yd48ibv276fick-findutils-4.6.0/libexec  /nix/store/f07sgxxhq5ysc92gy0yd48ibv276fick-findutils-4.6.0/bin
checking for references to /build in /nix/store/f07sgxxhq5ysc92gy0yd48ibv276fick-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/mmrpfl978dnl5msc5jrx25xp0yxs98n1-findutils-4.6.0-info
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/mmrpfl978dnl5msc5jrx25xp0yxs98n1-findutils-4.6.0-info...
building '/nix/store/sy38sm75r6zgai3lsmhsf355wzh52d9p-stdenv-linux.drv'...
```
