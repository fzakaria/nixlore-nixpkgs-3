From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python.pkgs.python-language-server: init at 0.18.0
Date: Fri, 25 May 2018 10:13:13 +0000
Message-ID: <41061.c392008060@nixpkgs.nixlore.dev>
In-Reply-To: <41061@nixpkgs.nixlore.dev>
References: <41061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41061#issuecomment-392008060
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41061&attempt_id=dcef74c5-c443-4592-b4a5-1379a7f00b17)

Attempted: mypy

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yml98fqhs57yv4cpqhmzxm29mqapzwym-python3.6-mypy-0.600/lib  /nix/store/yml98fqhs57yv4cpqhmzxm29mqapzwym-python3.6-mypy-0.600/bin
patching script interpreter paths in /nix/store/yml98fqhs57yv4cpqhmzxm29mqapzwym-python3.6-mypy-0.600
/nix/store/yml98fqhs57yv4cpqhmzxm29mqapzwym-python3.6-mypy-0.600/lib/mypy/typeshed/tests/mypy_test.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/bin/python3"
/nix/store/yml98fqhs57yv4cpqhmzxm29mqapzwym-python3.6-mypy-0.600/lib/mypy/typeshed/tests/mypy_selftest.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/bin/python3"
/nix/store/yml98fqhs57yv4cpqhmzxm29mqapzwym-python3.6-mypy-0.600/lib/mypy/typeshed/tests/pytype_test.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/bin/python"
checking for references to /build in /nix/store/yml98fqhs57yv4cpqhmzxm29mqapzwym-python3.6-mypy-0.600...
wrapping `/nix/store/yml98fqhs57yv4cpqhmzxm29mqapzwym-python3.6-mypy-0.600/bin/dmypy'...
wrapping `/nix/store/yml98fqhs57yv4cpqhmzxm29mqapzwym-python3.6-mypy-0.600/bin/stubgen'...
wrapping `/nix/store/yml98fqhs57yv4cpqhmzxm29mqapzwym-python3.6-mypy-0.600/bin/mypy'...
```
