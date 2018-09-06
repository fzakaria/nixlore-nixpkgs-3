From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: patch `_setxkbmap` completion script
Date: Thu, 06 Sep 2018 13:51:49 +0000
Message-ID: <46152.c419101216@nixpkgs.nixlore.dev>
In-Reply-To: <46152@nixpkgs.nixlore.dev>
References: <46152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46152#issuecomment-419101216
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46152&attempt_id=4742e71c-1adb-451d-b8fc-f68303ed421b)

Attempted: zsh

Partial log (click to expand)
```
shrinking /nix/store/q7srvvrnp777r2341pfxybw6hvl2vv8i-zsh-5.6/lib/zsh/5.6/zsh/rlimits.so
shrinking /nix/store/q7srvvrnp777r2341pfxybw6hvl2vv8i-zsh-5.6/bin/zsh
shrinking /nix/store/q7srvvrnp777r2341pfxybw6hvl2vv8i-zsh-5.6/bin/zsh-5.6
gzipping man pages under /nix/store/q7srvvrnp777r2341pfxybw6hvl2vv8i-zsh-5.6/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q7srvvrnp777r2341pfxybw6hvl2vv8i-zsh-5.6/lib  /nix/store/q7srvvrnp777r2341pfxybw6hvl2vv8i-zsh-5.6/bin
patching script interpreter paths in /nix/store/q7srvvrnp777r2341pfxybw6hvl2vv8i-zsh-5.6
/nix/store/q7srvvrnp777r2341pfxybw6hvl2vv8i-zsh-5.6/share/zsh/5.6/functions/harden: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/q7srvvrnp777r2341pfxybw6hvl2vv8i-zsh-5.6...
/nix/store/q7srvvrnp777r2341pfxybw6hvl2vv8i-zsh-5.6
```
