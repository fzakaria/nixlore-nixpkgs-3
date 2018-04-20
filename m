From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: 806 -> 808
Date: Fri, 20 Apr 2018 11:59:04 +0000
Message-ID: <39228.c383073862@nixpkgs.nixlore.dev>
In-Reply-To: <39228@nixpkgs.nixlore.dev>
References: <39228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39228#issuecomment-383073862
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39228&attempt_id=f7656048-6d84-4f32-96d0-91ff9e272b98)

Attempted: j

Partial log (click to expand)
```
/nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/ld: i386:x86-64 architecture of input file `/build/source/unix/libedit64.a(fcns.o)' is incompatible with aarch64 output
/nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/ld: i386:x86-64 architecture of input file `/build/source/unix/libedit64.a(help.o)' is incompatible with aarch64 output
/nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/ld: /build/source/unix/libedit64.a(readline.o): unrecognized relocation (0x2) in section `.text'
/nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/ld: Is this version of the linker - (GNU Binutils) 2.30 - out of date ?
/nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/ld: final link failed: Bad value
collect2: error: ld returned 1 exit status
make: *** [/build/source/make/makefile:5: jconsole] Error 1
cp: cannot stat 'jconsole': No such file or directory
builder for '/nix/store/z1i0qzylbx1bwchx08lx2c1qhqg5828j-j-808.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/z1i0qzylbx1bwchx08lx2c1qhqg5828j-j-808.drv' failed
```
