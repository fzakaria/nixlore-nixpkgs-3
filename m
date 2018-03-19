From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Mon, 19 Mar 2018 03:13:44 +0000
Message-ID: <37196.c374089267@nixpkgs.nixlore.dev>
In-Reply-To: <37196@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#issuecomment-374089267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37196&attempt_id=27ef7452-0d58-40e8-a7ba-037079d1f12b)

Attempted: python2Packages.pyarrow

The following builds were skipped because they don't evaluate on aarch64-linux: python35Packages.pyarrow, python36Packages.pyarrow

Partial log (click to expand)
```
../../nix/store/x1ck7girhc5xwzd7wgr2kzj26gq5r9p2-python2.7-pandas-0.22.0/lib/python2.7/site-packages/pandas/tests/io/json/test_compression.py . [ 69%]
..s..ssss...s...s..                                                      [ 69%]
../../nix/store/x1ck7girhc5xwzd7wgr2kzj26gq5r9p2-python2.7-pandas-0.22.0/lib/python2.7/site-packages/pandas/tests/io/json/test_json_table_schema.py . [ 69%]
...................................                                      [ 70%]
../../nix/store/x1ck7girhc5xwzd7wgr2kzj26gq5r9p2-python2.7-pandas-0.22.0/lib/python2.7/site-packages/pandas/tests/io/json/test_normalize.py . [ 70%]
.............                                                            [ 70%]
../../nix/store/x1ck7girhc5xwzd7wgr2kzj26gq5r9p2-python2.7-pandas-0.22.0/lib/python2.7/site-packages/pandas/tests/io/json/test_pandas.py . [ 70%]
building of '/nix/store/rc8nf3sl2vr780kdalllkgfkcsgbn8a9-python2.7-pandas-0.22.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/bj0sj1nq1nj66ffcy9hdr7svbvqbgmnb-python2.7-pyarrow-0.8.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/bj0sj1nq1nj66ffcy9hdr7svbvqbgmnb-python2.7-pyarrow-0.8.0.drv' failed
```
