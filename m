From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mypy: 0.580 -> 0.590
Date: Fri, 20 Apr 2018 09:16:57 +0000
Message-ID: <39211.c383037542@nixpkgs.nixlore.dev>
In-Reply-To: <39211@nixpkgs.nixlore.dev>
References: <39211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39211#issuecomment-383037542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39211&attempt_id=6c3f2791-dc43-4bff-a5d4-20c2a6ec1750)

Attempted: mypy

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/949glp2ll51fziqzy2xnma6zvvn6ihlq-mypy-0.590/lib  /nix/store/949glp2ll51fziqzy2xnma6zvvn6ihlq-mypy-0.590/bin
patching script interpreter paths in /nix/store/949glp2ll51fziqzy2xnma6zvvn6ihlq-mypy-0.590
/nix/store/949glp2ll51fziqzy2xnma6zvvn6ihlq-mypy-0.590/lib/mypy/typeshed/tests/mypy_test.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/bin/python3"
/nix/store/949glp2ll51fziqzy2xnma6zvvn6ihlq-mypy-0.590/lib/mypy/typeshed/tests/pytype_test.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/bin/python"
/nix/store/949glp2ll51fziqzy2xnma6zvvn6ihlq-mypy-0.590/lib/mypy/typeshed/tests/mypy_selftest.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/949glp2ll51fziqzy2xnma6zvvn6ihlq-mypy-0.590...
wrapping `/nix/store/949glp2ll51fziqzy2xnma6zvvn6ihlq-mypy-0.590/bin/dmypy'...
wrapping `/nix/store/949glp2ll51fziqzy2xnma6zvvn6ihlq-mypy-0.590/bin/mypy'...
wrapping `/nix/store/949glp2ll51fziqzy2xnma6zvvn6ihlq-mypy-0.590/bin/stubgen'...
```
