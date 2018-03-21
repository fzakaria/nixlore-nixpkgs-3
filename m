From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xinit: 1.3.4 -> 1.4.0
Date: Wed, 21 Mar 2018 15:35:35 +0000
Message-ID: <37575.c374981903@nixpkgs.nixlore.dev>
In-Reply-To: <37575@nixpkgs.nixlore.dev>
References: <37575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37575#issuecomment-374981903
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37575&attempt_id=c40896d4-a625-4877-9bd0-0ff292dd4cf1)

Attempted: xorg.xinit

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bxyqz9d31nzmjxahn97f60706ck895sw-xinit-1.4.0
shrinking /nix/store/bxyqz9d31nzmjxahn97f60706ck895sw-xinit-1.4.0/bin/xinit
gzipping man pages under /nix/store/bxyqz9d31nzmjxahn97f60706ck895sw-xinit-1.4.0/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bxyqz9d31nzmjxahn97f60706ck895sw-xinit-1.4.0/bin
patching script interpreter paths in /nix/store/bxyqz9d31nzmjxahn97f60706ck895sw-xinit-1.4.0
/nix/store/bxyqz9d31nzmjxahn97f60706ck895sw-xinit-1.4.0/bin/startx: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/bxyqz9d31nzmjxahn97f60706ck895sw-xinit-1.4.0...
/nix/store/bxyqz9d31nzmjxahn97f60706ck895sw-xinit-1.4.0
```
