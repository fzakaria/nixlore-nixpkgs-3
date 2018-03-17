From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tablib: fix build
Date: Sat, 17 Mar 2018 19:30:28 +0000
Message-ID: <37247.c373946540@nixpkgs.nixlore.dev>
In-Reply-To: <37247@nixpkgs.nixlore.dev>
References: <37247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37247#issuecomment-373946540
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37247&attempt_id=30f504fa-3e61-4eb1-8a2c-754f5d8f0621)

Attempted: python2.pkgs.tablib, python3.pkgs.tablib

Partial log (click to expand)
```
.....                                                                    [ 67%]
../../nix/store/x1ck7girhc5xwzd7wgr2kzj26gq5r9p2-python2.7-pandas-0.22.0/lib/python2.7/site-packages/pandas/tests/io/formats/test_eng_formatting.py . [ 67%]
.....                                                                    [ 67%]
../../nix/store/x1ck7girhc5xwzd7wgr2kzj26gq5r9p2-python2.7-pandas-0.22.0/lib/python2.7/site-packages/pandas/tests/io/formats/test_format.py . [ 67%]
........................................................................ [ 66%]
building of '/nix/store/rc8nf3sl2vr780kdalllkgfkcsgbn8a9-python2.7-pandas-0.22.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/p5hmrz270b1dv18zpwxdsajcb9f3ggqc-python2.7-tablib-0.12.1.drv': 1 dependencies couldn't be built
building of '/nix/store/223j1d7rmawq7jlv48v489lnrky6cisa-python3.6-pandas-0.22.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/vlb9imhhk0rvi87y6vbnd5hr5w8zysaj-python3.6-tablib-0.12.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/p5hmrz270b1dv18zpwxdsajcb9f3ggqc-python2.7-tablib-0.12.1.drv', '/nix/store/vlb9imhhk0rvi87y6vbnd5hr5w8zysaj-python3.6-tablib-0.12.1.drv' failed
```
