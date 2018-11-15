From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bison: 3.1 -> 3.2.1
Date: Thu, 15 Nov 2018 18:14:32 +0000
Message-ID: <49454.c439138194@nixpkgs.nixlore.dev>
In-Reply-To: <49454@nixpkgs.nixlore.dev>
References: <49454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49454#issuecomment-439138194
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49454&attempt_id=c92050b9-50d5-427f-9b3b-385f08b7ad2b)

Attempted: bison

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ln1ljc7npv59zxrpx9phvdlr2sdhvhv4-bison-3.2.1
shrinking /nix/store/ln1ljc7npv59zxrpx9phvdlr2sdhvhv4-bison-3.2.1/bin/bison
gzipping man pages under /nix/store/ln1ljc7npv59zxrpx9phvdlr2sdhvhv4-bison-3.2.1/share/man/
strip is /nix/store/53d3iay2ywwsfl0jzwm8pw7g8729h10g-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ln1ljc7npv59zxrpx9phvdlr2sdhvhv4-bison-3.2.1/lib  /nix/store/ln1ljc7npv59zxrpx9phvdlr2sdhvhv4-bison-3.2.1/bin
patching script interpreter paths in /nix/store/ln1ljc7npv59zxrpx9phvdlr2sdhvhv4-bison-3.2.1
/nix/store/ln1ljc7npv59zxrpx9phvdlr2sdhvhv4-bison-3.2.1/bin/yacc: interpreter directive changed from " /bin/sh" to "/nix/store/92wga5y76jxxwp60gkbsw1wlixlz7jqx-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ln1ljc7npv59zxrpx9phvdlr2sdhvhv4-bison-3.2.1...
/nix/store/ln1ljc7npv59zxrpx9phvdlr2sdhvhv4-bison-3.2.1
```
