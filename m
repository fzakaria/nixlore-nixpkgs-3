From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: patch `_setxkbmap` completion script
Date: Thu, 20 Sep 2018 11:14:56 +0000
Message-ID: <46152.c423145383@nixpkgs.nixlore.dev>
In-Reply-To: <46152@nixpkgs.nixlore.dev>
References: <46152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46152#issuecomment-423145383
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46152&attempt_id=08477043-b1f5-4c49-843d-dc0e1776adee)

Attempted: zsh

Partial log (click to expand)
```
shrinking /nix/store/aaar10l4sx0hbmip7k5kk30acppzazq3-zsh-5.6.2/lib/zsh/5.6.2/zsh/pcre.so
shrinking /nix/store/aaar10l4sx0hbmip7k5kk30acppzazq3-zsh-5.6.2/lib/zsh/5.6.2/zsh/system.so
shrinking /nix/store/aaar10l4sx0hbmip7k5kk30acppzazq3-zsh-5.6.2/lib/zsh/5.6.2/zsh/compctl.so
gzipping man pages under /nix/store/aaar10l4sx0hbmip7k5kk30acppzazq3-zsh-5.6.2/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aaar10l4sx0hbmip7k5kk30acppzazq3-zsh-5.6.2/lib  /nix/store/aaar10l4sx0hbmip7k5kk30acppzazq3-zsh-5.6.2/bin
patching script interpreter paths in /nix/store/aaar10l4sx0hbmip7k5kk30acppzazq3-zsh-5.6.2
/nix/store/aaar10l4sx0hbmip7k5kk30acppzazq3-zsh-5.6.2/share/zsh/5.6.2/functions/harden: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/aaar10l4sx0hbmip7k5kk30acppzazq3-zsh-5.6.2...
/nix/store/aaar10l4sx0hbmip7k5kk30acppzazq3-zsh-5.6.2
```
