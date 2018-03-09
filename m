From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mypy: 0.560 -> 0.570
Date: Fri, 09 Mar 2018 10:20:02 +0000
Message-ID: <36624.c371772773@nixpkgs.nixlore.dev>
In-Reply-To: <36624@nixpkgs.nixlore.dev>
References: <36624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36624#issuecomment-371772773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36624&attempt_id=3d2894b6-7c75-4113-b273-6a29e2c482bd)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/v5ql72h9wf6k01a964s258mpcjjkaszq-mypy-0.570/lib  /nix/store/v5ql72h9wf6k01a964s258mpcjjkaszq-mypy-0.570/bin
patching script interpreter paths in /nix/store/v5ql72h9wf6k01a964s258mpcjjkaszq-mypy-0.570
/nix/store/v5ql72h9wf6k01a964s258mpcjjkaszq-mypy-0.570/lib/mypy/typeshed/tests/mypy_selftest.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/bin/python3"
/nix/store/v5ql72h9wf6k01a964s258mpcjjkaszq-mypy-0.570/lib/mypy/typeshed/tests/mypy_test.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/bin/python3"
/nix/store/v5ql72h9wf6k01a964s258mpcjjkaszq-mypy-0.570/lib/mypy/typeshed/tests/pytype_test.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/bin/python"
checking for references to /build in /nix/store/v5ql72h9wf6k01a964s258mpcjjkaszq-mypy-0.570...
wrapping `/nix/store/v5ql72h9wf6k01a964s258mpcjjkaszq-mypy-0.570/bin/stubgen'...
wrapping `/nix/store/v5ql72h9wf6k01a964s258mpcjjkaszq-mypy-0.570/bin/mypy'...
wrapping `/nix/store/v5ql72h9wf6k01a964s258mpcjjkaszq-mypy-0.570/bin/dmypy'...
/nix/store/v5ql72h9wf6k01a964s258mpcjjkaszq-mypy-0.570
```
