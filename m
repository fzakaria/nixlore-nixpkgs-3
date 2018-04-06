From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libedit: 20160903-3.1 -> 20170329-3.1
Date: Fri, 06 Apr 2018 20:28:51 +0000
Message-ID: <38528.c379368212@nixpkgs.nixlore.dev>
In-Reply-To: <38528@nixpkgs.nixlore.dev>
References: <38528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38528#issuecomment-379368212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38528&attempt_id=d399e972-7f06-45e0-97d6-41e5ae1cc605)

Attempted: libedit

Partial log (click to expand)
```
gzipping man pages under /nix/store/ypc37byfr7pqh02h1wwmlxn0qxfqm1rc-libedit-20170329-3.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ypc37byfr7pqh02h1wwmlxn0qxfqm1rc-libedit-20170329-3.1/lib
patching script interpreter paths in /nix/store/ypc37byfr7pqh02h1wwmlxn0qxfqm1rc-libedit-20170329-3.1
checking for references to /build in /nix/store/ypc37byfr7pqh02h1wwmlxn0qxfqm1rc-libedit-20170329-3.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/hiyrfy2n7si35d9dllacpsfyk9gp4apy-libedit-20170329-3.1-dev
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hiyrfy2n7si35d9dllacpsfyk9gp4apy-libedit-20170329-3.1-dev/lib
patching script interpreter paths in /nix/store/hiyrfy2n7si35d9dllacpsfyk9gp4apy-libedit-20170329-3.1-dev
checking for references to /build in /nix/store/hiyrfy2n7si35d9dllacpsfyk9gp4apy-libedit-20170329-3.1-dev...
```
