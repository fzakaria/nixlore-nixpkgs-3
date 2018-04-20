From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mypy: 0.580 -> 0.590
Date: Fri, 20 Apr 2018 09:17:10 +0000
Message-ID: <39211.c383037599@nixpkgs.nixlore.dev>
In-Reply-To: <39211@nixpkgs.nixlore.dev>
References: <39211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39211#issuecomment-383037599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39211&attempt_id=878c795b-10ba-43c0-9d85-5b737ba27ef9)

Attempted: mypy

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/djmwnyyzk1bmhlpapp7l469fcgd6y5cs-mypy-0.590/lib  /nix/store/djmwnyyzk1bmhlpapp7l469fcgd6y5cs-mypy-0.590/bin
patching script interpreter paths in /nix/store/djmwnyyzk1bmhlpapp7l469fcgd6y5cs-mypy-0.590
/nix/store/djmwnyyzk1bmhlpapp7l469fcgd6y5cs-mypy-0.590/lib/mypy/typeshed/tests/mypy_selftest.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/qxix1jzfslmcbd75b024sgz704r94qxl-python3-3.6.5/bin/python3"
/nix/store/djmwnyyzk1bmhlpapp7l469fcgd6y5cs-mypy-0.590/lib/mypy/typeshed/tests/mypy_test.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/qxix1jzfslmcbd75b024sgz704r94qxl-python3-3.6.5/bin/python3"
/nix/store/djmwnyyzk1bmhlpapp7l469fcgd6y5cs-mypy-0.590/lib/mypy/typeshed/tests/pytype_test.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/qxix1jzfslmcbd75b024sgz704r94qxl-python3-3.6.5/bin/python"
checking for references to /build in /nix/store/djmwnyyzk1bmhlpapp7l469fcgd6y5cs-mypy-0.590...
wrapping `/nix/store/djmwnyyzk1bmhlpapp7l469fcgd6y5cs-mypy-0.590/bin/stubgen'...
wrapping `/nix/store/djmwnyyzk1bmhlpapp7l469fcgd6y5cs-mypy-0.590/bin/mypy'...
wrapping `/nix/store/djmwnyyzk1bmhlpapp7l469fcgd6y5cs-mypy-0.590/bin/dmypy'...
/nix/store/djmwnyyzk1bmhlpapp7l469fcgd6y5cs-mypy-0.590
```
