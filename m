From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.mypy: 0.630 -> 0.641
Date: Wed, 24 Oct 2018 18:33:30 +0000
Message-ID: <49066.c432777082@nixpkgs.nixlore.dev>
In-Reply-To: <49066@nixpkgs.nixlore.dev>
References: <49066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49066#issuecomment-432777082
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49066&attempt_id=dfd8f1ca-a16d-485f-a551-a142680c68b2)

Attempted: python36Packages.mypy

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/q319pzmbq0r8vfgj051asnqnxxv5jin9-python3.6-mypy-0.641/lib  /nix/store/q319pzmbq0r8vfgj051asnqnxxv5jin9-python3.6-mypy-0.641/bin
patching script interpreter paths in /nix/store/q319pzmbq0r8vfgj051asnqnxxv5jin9-python3.6-mypy-0.641
/nix/store/q319pzmbq0r8vfgj051asnqnxxv5jin9-python3.6-mypy-0.641/lib/python3.6/site-packages/mypy/typeshed/tests/check_consistent.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python3"
/nix/store/q319pzmbq0r8vfgj051asnqnxxv5jin9-python3.6-mypy-0.641/lib/python3.6/site-packages/mypy/typeshed/tests/mypy_selftest.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python3"
/nix/store/q319pzmbq0r8vfgj051asnqnxxv5jin9-python3.6-mypy-0.641/lib/python3.6/site-packages/mypy/typeshed/tests/mypy_test.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python3"
/nix/store/q319pzmbq0r8vfgj051asnqnxxv5jin9-python3.6-mypy-0.641/lib/python3.6/site-packages/mypy/typeshed/tests/pytype_test.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/q319pzmbq0r8vfgj051asnqnxxv5jin9-python3.6-mypy-0.641...
wrapping `/nix/store/q319pzmbq0r8vfgj051asnqnxxv5jin9-python3.6-mypy-0.641/bin/stubgen'...
wrapping `/nix/store/q319pzmbq0r8vfgj051asnqnxxv5jin9-python3.6-mypy-0.641/bin/mypy'...
wrapping `/nix/store/q319pzmbq0r8vfgj051asnqnxxv5jin9-python3.6-mypy-0.641/bin/dmypy'...
```
