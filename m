From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pythonPackages.outcome, pythonPackages.trio
Date: Fri, 11 May 2018 17:14:49 +0000
Message-ID: <40191.c388427331@nixpkgs.nixlore.dev>
In-Reply-To: <40191@nixpkgs.nixlore.dev>
References: <40191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40191#issuecomment-388427331
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40191&attempt_id=fa1d690a-1842-4e69-b5d9-14c9674f62a9)

Attempted: python3.pkgs.trio

Partial log (click to expand)
```

            """
        try:
>           return Value(sync_fn(*args))
E           OSError: protocol not found

trio/_core/_result.py:33: OSError
============== 3 failed, 419 passed, 5 skipped in 536.54 seconds ===============
builder for '/nix/store/3gs3rc9jz1p7s68f2wbpr0dc68a7fxh2-python3.6-trio-0.4.0.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/3gs3rc9jz1p7s68f2wbpr0dc68a7fxh2-python3.6-trio-0.4.0.drv' failed
```
