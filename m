From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mypy: 0.560 -> 0.570
Date: Fri, 09 Mar 2018 10:20:30 +0000
Message-ID: <36624.c371772890@nixpkgs.nixlore.dev>
In-Reply-To: <36624@nixpkgs.nixlore.dev>
References: <36624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36624#issuecomment-371772890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36624&attempt_id=edaf237b-f72e-4703-b07c-01d4e1ffc34f)

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l02l22s5ngjfmc8gknw31k67h9hlbbvp-mypy-0.570/lib  /nix/store/l02l22s5ngjfmc8gknw31k67h9hlbbvp-mypy-0.570/bin
patching script interpreter paths in /nix/store/l02l22s5ngjfmc8gknw31k67h9hlbbvp-mypy-0.570
/nix/store/l02l22s5ngjfmc8gknw31k67h9hlbbvp-mypy-0.570/lib/mypy/typeshed/tests/mypy_selftest.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/lvyjha5gq7a0dllynjj9i21fk88kvs88-python3-3.6.4/bin/python3"
/nix/store/l02l22s5ngjfmc8gknw31k67h9hlbbvp-mypy-0.570/lib/mypy/typeshed/tests/pytype_test.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/lvyjha5gq7a0dllynjj9i21fk88kvs88-python3-3.6.4/bin/python"
/nix/store/l02l22s5ngjfmc8gknw31k67h9hlbbvp-mypy-0.570/lib/mypy/typeshed/tests/mypy_test.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/lvyjha5gq7a0dllynjj9i21fk88kvs88-python3-3.6.4/bin/python3"
wrapping `/nix/store/l02l22s5ngjfmc8gknw31k67h9hlbbvp-mypy-0.570/bin/dmypy'...
wrapping `/nix/store/l02l22s5ngjfmc8gknw31k67h9hlbbvp-mypy-0.570/bin/mypy'...
wrapping `/nix/store/l02l22s5ngjfmc8gknw31k67h9hlbbvp-mypy-0.570/bin/stubgen'...
```
