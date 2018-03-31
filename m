From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mypy: 0.570 -> 0.580
Date: Sat, 31 Mar 2018 09:15:37 +0000
Message-ID: <38197.c377679067@nixpkgs.nixlore.dev>
In-Reply-To: <38197@nixpkgs.nixlore.dev>
References: <38197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38197#issuecomment-377679067
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38197&attempt_id=8a378e02-ad40-4a91-9af9-99a452a939f9)

Attempted: mypy

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wpqmfyr8ppqhrp7rfpy08xc6kap6xhhm-mypy-0.580/lib  /nix/store/wpqmfyr8ppqhrp7rfpy08xc6kap6xhhm-mypy-0.580/bin
patching script interpreter paths in /nix/store/wpqmfyr8ppqhrp7rfpy08xc6kap6xhhm-mypy-0.580
/nix/store/wpqmfyr8ppqhrp7rfpy08xc6kap6xhhm-mypy-0.580/lib/mypy/typeshed/tests/mypy_selftest.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/mxrl6zan6h63cwl62bd91bgaghz2d94y-python3-3.6.4/bin/python3"
/nix/store/wpqmfyr8ppqhrp7rfpy08xc6kap6xhhm-mypy-0.580/lib/mypy/typeshed/tests/mypy_test.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/mxrl6zan6h63cwl62bd91bgaghz2d94y-python3-3.6.4/bin/python3"
/nix/store/wpqmfyr8ppqhrp7rfpy08xc6kap6xhhm-mypy-0.580/lib/mypy/typeshed/tests/pytype_test.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/mxrl6zan6h63cwl62bd91bgaghz2d94y-python3-3.6.4/bin/python"
wrapping `/nix/store/wpqmfyr8ppqhrp7rfpy08xc6kap6xhhm-mypy-0.580/bin/dmypy'...
wrapping `/nix/store/wpqmfyr8ppqhrp7rfpy08xc6kap6xhhm-mypy-0.580/bin/mypy'...
wrapping `/nix/store/wpqmfyr8ppqhrp7rfpy08xc6kap6xhhm-mypy-0.580/bin/stubgen'...
```
