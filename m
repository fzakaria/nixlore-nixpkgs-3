From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mypy: 0.590 -> 0.600
Date: Mon, 07 May 2018 07:31:27 +0000
Message-ID: <40077.c386982933@nixpkgs.nixlore.dev>
In-Reply-To: <40077@nixpkgs.nixlore.dev>
References: <40077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40077#issuecomment-386982933
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40077&attempt_id=9f9bec89-fd46-4fd9-b887-e0831852c0c1)

Attempted: mypy

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/7dm5b42k3gcr97dpfp6a98n4ym9n43xm-mypy-0.600/lib  /nix/store/7dm5b42k3gcr97dpfp6a98n4ym9n43xm-mypy-0.600/bin
patching script interpreter paths in /nix/store/7dm5b42k3gcr97dpfp6a98n4ym9n43xm-mypy-0.600
/nix/store/7dm5b42k3gcr97dpfp6a98n4ym9n43xm-mypy-0.600/lib/mypy/typeshed/tests/mypy_selftest.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/wsqdmbvnl02jfl2897nfwx407plj79dp-python3-3.6.5/bin/python3"
/nix/store/7dm5b42k3gcr97dpfp6a98n4ym9n43xm-mypy-0.600/lib/mypy/typeshed/tests/mypy_test.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/wsqdmbvnl02jfl2897nfwx407plj79dp-python3-3.6.5/bin/python3"
/nix/store/7dm5b42k3gcr97dpfp6a98n4ym9n43xm-mypy-0.600/lib/mypy/typeshed/tests/pytype_test.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/wsqdmbvnl02jfl2897nfwx407plj79dp-python3-3.6.5/bin/python"
checking for references to /build in /nix/store/7dm5b42k3gcr97dpfp6a98n4ym9n43xm-mypy-0.600...
wrapping `/nix/store/7dm5b42k3gcr97dpfp6a98n4ym9n43xm-mypy-0.600/bin/stubgen'...
wrapping `/nix/store/7dm5b42k3gcr97dpfp6a98n4ym9n43xm-mypy-0.600/bin/mypy'...
wrapping `/nix/store/7dm5b42k3gcr97dpfp6a98n4ym9n43xm-mypy-0.600/bin/dmypy'...
/nix/store/7dm5b42k3gcr97dpfp6a98n4ym9n43xm-mypy-0.600
```
