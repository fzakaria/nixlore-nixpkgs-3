From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mypy: 0.560 -> 0.570
Date: Fri, 09 Mar 2018 10:20:10 +0000
Message-ID: <36624.c371772811@nixpkgs.nixlore.dev>
In-Reply-To: <36624@nixpkgs.nixlore.dev>
References: <36624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36624#issuecomment-371772811
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36624&attempt_id=8b5a827a-277e-4735-afa1-5033ba47946e)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ml19prlfk05s39z9252ppjs31ryjfn36-mypy-0.570/lib  /nix/store/ml19prlfk05s39z9252ppjs31ryjfn36-mypy-0.570/bin
patching script interpreter paths in /nix/store/ml19prlfk05s39z9252ppjs31ryjfn36-mypy-0.570
/nix/store/ml19prlfk05s39z9252ppjs31ryjfn36-mypy-0.570/lib/mypy/typeshed/tests/mypy_selftest.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3"
/nix/store/ml19prlfk05s39z9252ppjs31ryjfn36-mypy-0.570/lib/mypy/typeshed/tests/mypy_test.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3"
/nix/store/ml19prlfk05s39z9252ppjs31ryjfn36-mypy-0.570/lib/mypy/typeshed/tests/pytype_test.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python"
checking for references to /build in /nix/store/ml19prlfk05s39z9252ppjs31ryjfn36-mypy-0.570...
wrapping `/nix/store/ml19prlfk05s39z9252ppjs31ryjfn36-mypy-0.570/bin/dmypy'...
wrapping `/nix/store/ml19prlfk05s39z9252ppjs31ryjfn36-mypy-0.570/bin/mypy'...
wrapping `/nix/store/ml19prlfk05s39z9252ppjs31ryjfn36-mypy-0.570/bin/stubgen'...
```
