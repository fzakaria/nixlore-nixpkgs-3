From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.cython: Disable tests on aarch64
Date: Mon, 04 Jun 2018 15:47:42 +0000
Message-ID: <41453.c394403533@nixpkgs.nixlore.dev>
In-Reply-To: <41453@nixpkgs.nixlore.dev>
References: <41453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41453#issuecomment-394403533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41453&attempt_id=ef7ee201-8991-4330-8fb0-e057b60ad9f0)

Attempted: python36Packages.cython

Partial log (click to expand)
```
shrinking /nix/store/8p0bgxylavg1l4r3wd0wwmrhkmp2n4dq-python3.6-Cython-0.28.2/lib/python3.6/site-packages/Cython/Tempita/_tempita.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/8p0bgxylavg1l4r3wd0wwmrhkmp2n4dq-python3.6-Cython-0.28.2/lib/python3.6/site-packages/Cython/StringIOTree.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8p0bgxylavg1l4r3wd0wwmrhkmp2n4dq-python3.6-Cython-0.28.2/lib  /nix/store/8p0bgxylavg1l4r3wd0wwmrhkmp2n4dq-python3.6-Cython-0.28.2/bin
patching script interpreter paths in /nix/store/8p0bgxylavg1l4r3wd0wwmrhkmp2n4dq-python3.6-Cython-0.28.2
checking for references to /build in /nix/store/8p0bgxylavg1l4r3wd0wwmrhkmp2n4dq-python3.6-Cython-0.28.2...
wrapping `/nix/store/8p0bgxylavg1l4r3wd0wwmrhkmp2n4dq-python3.6-Cython-0.28.2/bin/cythonize'...
wrapping `/nix/store/8p0bgxylavg1l4r3wd0wwmrhkmp2n4dq-python3.6-Cython-0.28.2/bin/cython'...
wrapping `/nix/store/8p0bgxylavg1l4r3wd0wwmrhkmp2n4dq-python3.6-Cython-0.28.2/bin/cygdb'...
/nix/store/8p0bgxylavg1l4r3wd0wwmrhkmp2n4dq-python3.6-Cython-0.28.2
```
