From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python.pkgs.python-language-server: init at 0.18.0
Date: Fri, 25 May 2018 10:13:26 +0000
Message-ID: <41061.c392008114@nixpkgs.nixlore.dev>
In-Reply-To: <41061@nixpkgs.nixlore.dev>
References: <41061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41061#issuecomment-392008114
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41061&attempt_id=78840ca4-7902-460e-bd80-01cbb1c0c1c1)

Attempted: mypy

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/6qyg340bb2xs8jwb261n88gwivx81kip-python3.6-mypy-0.600/lib  /nix/store/6qyg340bb2xs8jwb261n88gwivx81kip-python3.6-mypy-0.600/bin
patching script interpreter paths in /nix/store/6qyg340bb2xs8jwb261n88gwivx81kip-python3.6-mypy-0.600
/nix/store/6qyg340bb2xs8jwb261n88gwivx81kip-python3.6-mypy-0.600/lib/mypy/typeshed/tests/mypy_selftest.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/qdcj04rnk8kb34zjrfzg8gfgl6svfcr8-python3-3.6.5/bin/python3"
/nix/store/6qyg340bb2xs8jwb261n88gwivx81kip-python3.6-mypy-0.600/lib/mypy/typeshed/tests/mypy_test.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/qdcj04rnk8kb34zjrfzg8gfgl6svfcr8-python3-3.6.5/bin/python3"
/nix/store/6qyg340bb2xs8jwb261n88gwivx81kip-python3.6-mypy-0.600/lib/mypy/typeshed/tests/pytype_test.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/qdcj04rnk8kb34zjrfzg8gfgl6svfcr8-python3-3.6.5/bin/python"
checking for references to /build in /nix/store/6qyg340bb2xs8jwb261n88gwivx81kip-python3.6-mypy-0.600...
wrapping `/nix/store/6qyg340bb2xs8jwb261n88gwivx81kip-python3.6-mypy-0.600/bin/stubgen'...
wrapping `/nix/store/6qyg340bb2xs8jwb261n88gwivx81kip-python3.6-mypy-0.600/bin/mypy'...
wrapping `/nix/store/6qyg340bb2xs8jwb261n88gwivx81kip-python3.6-mypy-0.600/bin/dmypy'...
/nix/store/6qyg340bb2xs8jwb261n88gwivx81kip-python3.6-mypy-0.600
```
