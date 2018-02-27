From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiodbc: 3.52.8 -> 3.52.12
Date: Tue, 27 Feb 2018 05:43:21 +0000
Message-ID: <35777.c368754500@nixpkgs.nixlore.dev>
In-Reply-To: <35777@nixpkgs.nixlore.dev>
References: <35777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35777#issuecomment-368754500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35777&attempt_id=b2cbf8a8-55e6-4109-9452-74b54192d0d6)

Partial log (click to expand)
```
shrinking /nix/store/253wjz6c1fkj3af92qa1yrfwsr21agr3-libiodbc-3.52.12/bin/iodbctestw
shrinking /nix/store/253wjz6c1fkj3af92qa1yrfwsr21agr3-libiodbc-3.52.12/bin/iodbctest
shrinking /nix/store/253wjz6c1fkj3af92qa1yrfwsr21agr3-libiodbc-3.52.12/lib/libiodbcinst.so.2.1.25
shrinking /nix/store/253wjz6c1fkj3af92qa1yrfwsr21agr3-libiodbc-3.52.12/lib/libiodbc.so.2.1.25
gzipping man pages under /nix/store/253wjz6c1fkj3af92qa1yrfwsr21agr3-libiodbc-3.52.12/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/253wjz6c1fkj3af92qa1yrfwsr21agr3-libiodbc-3.52.12/lib  /nix/store/253wjz6c1fkj3af92qa1yrfwsr21agr3-libiodbc-3.52.12/bin 
patching script interpreter paths in /nix/store/253wjz6c1fkj3af92qa1yrfwsr21agr3-libiodbc-3.52.12
/nix/store/253wjz6c1fkj3af92qa1yrfwsr21agr3-libiodbc-3.52.12/bin/iodbc-config: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-libiodbc-3.52.12.drv-0 in /nix/store/253wjz6c1fkj3af92qa1yrfwsr21agr3-libiodbc-3.52.12...
```
