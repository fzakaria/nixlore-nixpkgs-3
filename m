From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pythonPackages.outcome, pythonPackages.trio
Date: Fri, 11 May 2018 16:59:36 +0000
Message-ID: <40191.c388423312@nixpkgs.nixlore.dev>
In-Reply-To: <40191@nixpkgs.nixlore.dev>
References: <40191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40191#issuecomment-388423312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40191&attempt_id=0663ea13-0442-48d2-85bc-4b9dd9c206f7)

Attempted: python3.pkgs.trio

Partial log (click to expand)
```

            """
        try:
>           return Value(sync_fn(*args))
E           OSError: protocol not found

trio/_core/_result.py:33: OSError
=============== 3 failed, 419 passed, 5 skipped in 19.60 seconds ===============
builder for '/nix/store/s7r7xjgdwc1zzkpjlbd2zxpj5a08x6lj-python3.6-trio-0.4.0.drv' failed with exit code 1
error: build of '/nix/store/s7r7xjgdwc1zzkpjlbd2zxpj5a08x6lj-python3.6-trio-0.4.0.drv' failed
```
