From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python.pkgs.python-language-server: init at 0.18.0
Date: Fri, 25 May 2018 10:13:15 +0000
Message-ID: <41061.c392008068@nixpkgs.nixlore.dev>
In-Reply-To: <41061@nixpkgs.nixlore.dev>
References: <41061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41061#issuecomment-392008068
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41061&attempt_id=90d335a0-7750-4ff7-b92e-b95c4047c09e)

Attempted: mypy

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/icg5a777kh9afsrx1ij3n4cq5bq76zvm-python3.6-mypy-0.600/lib  /nix/store/icg5a777kh9afsrx1ij3n4cq5bq76zvm-python3.6-mypy-0.600/bin
patching script interpreter paths in /nix/store/icg5a777kh9afsrx1ij3n4cq5bq76zvm-python3.6-mypy-0.600
/nix/store/icg5a777kh9afsrx1ij3n4cq5bq76zvm-python3.6-mypy-0.600/lib/mypy/typeshed/tests/mypy_selftest.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sm6n6vgc3gy064nnvc49b5g8a6n2cn8h-python3-3.6.5/bin/python3"
/nix/store/icg5a777kh9afsrx1ij3n4cq5bq76zvm-python3.6-mypy-0.600/lib/mypy/typeshed/tests/mypy_test.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sm6n6vgc3gy064nnvc49b5g8a6n2cn8h-python3-3.6.5/bin/python3"
/nix/store/icg5a777kh9afsrx1ij3n4cq5bq76zvm-python3.6-mypy-0.600/lib/mypy/typeshed/tests/pytype_test.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sm6n6vgc3gy064nnvc49b5g8a6n2cn8h-python3-3.6.5/bin/python"
wrapping `/nix/store/icg5a777kh9afsrx1ij3n4cq5bq76zvm-python3.6-mypy-0.600/bin/dmypy'...
wrapping `/nix/store/icg5a777kh9afsrx1ij3n4cq5bq76zvm-python3.6-mypy-0.600/bin/mypy'...
wrapping `/nix/store/icg5a777kh9afsrx1ij3n4cq5bq76zvm-python3.6-mypy-0.600/bin/stubgen'...
```
