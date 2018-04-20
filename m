From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mypy: 0.580 -> 0.590
Date: Fri, 20 Apr 2018 09:16:59 +0000
Message-ID: <39211.c383037555@nixpkgs.nixlore.dev>
In-Reply-To: <39211@nixpkgs.nixlore.dev>
References: <39211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39211#issuecomment-383037555
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39211&attempt_id=0d8d1a7f-6a61-4ec4-b307-5b2d8980557c)

Attempted: mypy

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ml5a3nslhpx3swr3nyfbrrg3x4by39rk-mypy-0.590/lib  /nix/store/ml5a3nslhpx3swr3nyfbrrg3x4by39rk-mypy-0.590/bin
patching script interpreter paths in /nix/store/ml5a3nslhpx3swr3nyfbrrg3x4by39rk-mypy-0.590
/nix/store/ml5a3nslhpx3swr3nyfbrrg3x4by39rk-mypy-0.590/lib/mypy/typeshed/tests/mypy_selftest.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sm6n6vgc3gy064nnvc49b5g8a6n2cn8h-python3-3.6.5/bin/python3"
/nix/store/ml5a3nslhpx3swr3nyfbrrg3x4by39rk-mypy-0.590/lib/mypy/typeshed/tests/pytype_test.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sm6n6vgc3gy064nnvc49b5g8a6n2cn8h-python3-3.6.5/bin/python"
/nix/store/ml5a3nslhpx3swr3nyfbrrg3x4by39rk-mypy-0.590/lib/mypy/typeshed/tests/mypy_test.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sm6n6vgc3gy064nnvc49b5g8a6n2cn8h-python3-3.6.5/bin/python3"
wrapping `/nix/store/ml5a3nslhpx3swr3nyfbrrg3x4by39rk-mypy-0.590/bin/dmypy'...
wrapping `/nix/store/ml5a3nslhpx3swr3nyfbrrg3x4by39rk-mypy-0.590/bin/mypy'...
wrapping `/nix/store/ml5a3nslhpx3swr3nyfbrrg3x4by39rk-mypy-0.590/bin/stubgen'...
```
