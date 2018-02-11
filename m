From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pynacl: 0.3.0 -> 1.2.1
Date: Sun, 11 Feb 2018 00:22:51 +0000
Message-ID: <34826.c364707763@nixpkgs.nixlore.dev>
In-Reply-To: <34826@nixpkgs.nixlore.dev>
References: <34826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34826#issuecomment-364707763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34826&attempt_id=abfd56b3-a062-4cb7-91c3-69ac5c68f472)

Partial log (click to expand)
```
>               '%.2fms') % (runtime, self.settings.deadline)
            )
E           hypothesis.errors.DeadlineExceeded: Test took 2947.81ms, which exceeds the deadline of 1500.00ms

/nix/store/gck74417yqh4gydgcb5mzkmqqvgmzzsy-python3.6-hypothesis-3.27.0/lib/python3.6/site-packages/hypothesis/core.py:542: DeadlineExceeded
---------------------------------- Hypothesis ----------------------------------
Falsifying example: test_pwhash_str_and_verify(password='     ')
============== 1 failed, 4519 passed, 4 skipped in 219.87 seconds ==============
builder for '/nix/store/n2iwkdx3dblrm63qxp1lr1hkrlg98wbn-python3.6-pynacl-1.2.1.drv' failed with exit code 1
error: build of '/nix/store/5i8zv2nms5019rkdjparpxs6jpjiv7wm-python2.7-pynacl-1.2.1.drv', '/nix/store/n2iwkdx3dblrm63qxp1lr1hkrlg98wbn-python3.6-pynacl-1.2.1.drv' failed
```
