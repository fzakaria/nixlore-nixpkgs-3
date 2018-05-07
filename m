From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mypy: 0.590 -> 0.600
Date: Mon, 07 May 2018 07:31:11 +0000
Message-ID: <40077.c386982875@nixpkgs.nixlore.dev>
In-Reply-To: <40077@nixpkgs.nixlore.dev>
References: <40077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40077#issuecomment-386982875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40077&attempt_id=54c1fc54-5ab7-472b-9fa1-473a64946828)

Attempted: mypy

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cfgcx8c6gf66g2slzz13rqyvqcnprb2z-mypy-0.600/lib  /nix/store/cfgcx8c6gf66g2slzz13rqyvqcnprb2z-mypy-0.600/bin
patching script interpreter paths in /nix/store/cfgcx8c6gf66g2slzz13rqyvqcnprb2z-mypy-0.600
/nix/store/cfgcx8c6gf66g2slzz13rqyvqcnprb2z-mypy-0.600/lib/mypy/typeshed/tests/mypy_selftest.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sm6n6vgc3gy064nnvc49b5g8a6n2cn8h-python3-3.6.5/bin/python3"
/nix/store/cfgcx8c6gf66g2slzz13rqyvqcnprb2z-mypy-0.600/lib/mypy/typeshed/tests/mypy_test.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sm6n6vgc3gy064nnvc49b5g8a6n2cn8h-python3-3.6.5/bin/python3"
/nix/store/cfgcx8c6gf66g2slzz13rqyvqcnprb2z-mypy-0.600/lib/mypy/typeshed/tests/pytype_test.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sm6n6vgc3gy064nnvc49b5g8a6n2cn8h-python3-3.6.5/bin/python"
wrapping `/nix/store/cfgcx8c6gf66g2slzz13rqyvqcnprb2z-mypy-0.600/bin/dmypy'...
wrapping `/nix/store/cfgcx8c6gf66g2slzz13rqyvqcnprb2z-mypy-0.600/bin/mypy'...
wrapping `/nix/store/cfgcx8c6gf66g2slzz13rqyvqcnprb2z-mypy-0.600/bin/stubgen'...
```
