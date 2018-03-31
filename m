From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mypy: 0.570 -> 0.580
Date: Sat, 31 Mar 2018 09:15:41 +0000
Message-ID: <38197.c377679069@nixpkgs.nixlore.dev>
In-Reply-To: <38197@nixpkgs.nixlore.dev>
References: <38197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38197#issuecomment-377679069
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38197&attempt_id=7b7fb33f-caad-4b28-abff-837125bd47c7)

Attempted: mypy

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/8c92jr8k25fhyqy70fwm2v1rz6c4n4n2-mypy-0.580/lib  /nix/store/8c92jr8k25fhyqy70fwm2v1rz6c4n4n2-mypy-0.580/bin
patching script interpreter paths in /nix/store/8c92jr8k25fhyqy70fwm2v1rz6c4n4n2-mypy-0.580
/nix/store/8c92jr8k25fhyqy70fwm2v1rz6c4n4n2-mypy-0.580/lib/mypy/typeshed/tests/mypy_selftest.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/dm6n8imydr8bdhr4j6l6wwfx8h99h781-python3-3.6.4/bin/python3"
/nix/store/8c92jr8k25fhyqy70fwm2v1rz6c4n4n2-mypy-0.580/lib/mypy/typeshed/tests/mypy_test.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/dm6n8imydr8bdhr4j6l6wwfx8h99h781-python3-3.6.4/bin/python3"
/nix/store/8c92jr8k25fhyqy70fwm2v1rz6c4n4n2-mypy-0.580/lib/mypy/typeshed/tests/pytype_test.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/dm6n8imydr8bdhr4j6l6wwfx8h99h781-python3-3.6.4/bin/python"
checking for references to /build in /nix/store/8c92jr8k25fhyqy70fwm2v1rz6c4n4n2-mypy-0.580...
wrapping `/nix/store/8c92jr8k25fhyqy70fwm2v1rz6c4n4n2-mypy-0.580/bin/stubgen'...
wrapping `/nix/store/8c92jr8k25fhyqy70fwm2v1rz6c4n4n2-mypy-0.580/bin/mypy'...
wrapping `/nix/store/8c92jr8k25fhyqy70fwm2v1rz6c4n4n2-mypy-0.580/bin/dmypy'...
/nix/store/8c92jr8k25fhyqy70fwm2v1rz6c4n4n2-mypy-0.580
```
