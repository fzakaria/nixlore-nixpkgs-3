From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_libical:_2.0.0_=E2=86=92_3.0.3?=
Date: Fri, 29 Jun 2018 17:08:50 +0000
Message-ID: <42762.c401416525@nixpkgs.nixlore.dev>
In-Reply-To: <42762@nixpkgs.nixlore.dev>
References: <42762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42762#issuecomment-401416525
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42762&attempt_id=7465e85d-780f-4a05-a0b8-1161263cda8f)

Attempted: libical

The following builds were skipped because they don't evaluate on x86_64-darwin: gnome3.california, xfce.orage, xfce4-13.orage

Partial log (click to expand)
```
cannot build derivation '/nix/store/zgrphiskjcai66brjj8bhw7lk798sj6f-python3.6-traceback2-1.4.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/wjry5qsbb1xd4cl6jybcsrszy3gzirr3-python3.6-unittest2-1.1.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/fz0vc7qsgxdk2xl18858mm4jq80x77gf-python3.6-funcsigs-1.0.2.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/a5lng2ci91vjdxdd9pclssjc4rv83ms9-python3.6-mock-2.0.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/jcc8dky2vx0k94126p4j7lygd7fc4cb5-python3.6-pytest-3.6.2.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/lrd1qwjrf31ng4i0x1d15ax640xhqmgm-python3.6-pycairo-1.16.3.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/cw5gqn8wlqid1jclkd7kbcnh2zbzynnp-python3.6-pygobject-3.26.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/948giasr80w7vsx2k21v0m3hh8awkhhy-python3-3.6.6-env.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/jm1150sxw5v7jij7qm99arm2f321jz6p-libical-3.0.3.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/jm1150sxw5v7jij7qm99arm2f321jz6p-libical-3.0.3.drv' failed
```
