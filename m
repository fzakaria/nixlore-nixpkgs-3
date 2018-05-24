From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmailieer: 0.6 -> 0.8
Date: Thu, 24 May 2018 16:06:05 +0000
Message-ID: <40997.c391770326@nixpkgs.nixlore.dev>
In-Reply-To: <40997@nixpkgs.nixlore.dev>
References: <40997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40997#issuecomment-391770326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40997&attempt_id=116527e3-8d52-4e3f-bc05-795a037354e8)

Attempted: gmailieer

Partial log (click to expand)
```

----------------------------------------------------------------------
Ran 54 tests in 6.258s

FAILED (failures=1, skipped=7)
Test failed: <unittest.runner.TextTestResult run=54 errors=0 failures=1>
error: Test failed: <unittest.runner.TextTestResult run=54 errors=0 failures=1>
builder for '/nix/store/r4b4ay0d014n85i88890yax4l59ka6sh-python3.6-tqdm-4.21.0.drv' failed with exit code 1
cannot build derivation '/nix/store/c31v0nb1q74in34d3vxf3s2v8fqxzxk1-gmailieer.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/c31v0nb1q74in34d3vxf3s2v8fqxzxk1-gmailieer.drv' failed
```
