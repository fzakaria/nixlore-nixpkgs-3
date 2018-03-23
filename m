From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Fri, 23 Mar 2018 19:32:00 +0000
Message-ID: <37196.c375775373@nixpkgs.nixlore.dev>
In-Reply-To: <37196@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#issuecomment-375775373
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37196&attempt_id=cbd0a920-7052-4de4-b829-45e35cfb06ad)

Attempted: python2Packages.pyarrow

Partial log (click to expand)
```
ss......s........................sss.....ss......s.........ss..s..s..... [ 58%]
...s............sssssssssssssssssssssssssssssssssssssss...ss............ [ 58%]
...s.........s.................................ss........ss....sssssssss [ 59%]
sssssssssssssssssssssssssssss...................................ss...... [ 59%]
.............................ssssssssssssssssssssssssssssssssssssssss.xs [ 60%]
.ss                                                                      [ 60%]
../../nix/store/x1ck7girhc5xwzd7wgr2kzj26gq5r9p2-python2.7-pandas-0.22.0/lib/python2.7/site-packages/pandas/tests/io/test_html.py . [ 60%]
building of '/nix/store/rc8nf3sl2vr780kdalllkgfkcsgbn8a9-python2.7-pandas-0.22.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/g9nvfr6swx7givdxfmdm0m729psgvixn-python2.7-pyarrow-0.8.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/g9nvfr6swx7givdxfmdm0m729psgvixn-python2.7-pyarrow-0.8.0.drv' failed
```
