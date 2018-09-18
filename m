From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arelle: fix build, use current python3
Date: Tue, 18 Sep 2018 20:33:05 +0000
Message-ID: <46862.c422543267@nixpkgs.nixlore.dev>
In-Reply-To: <46862@nixpkgs.nixlore.dev>
References: <46862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46862#issuecomment-422543267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46862&attempt_id=1acb68c9-5f9d-4b18-8909-647eff488260)

Attempted: arelle

Partial log (click to expand)
```

----------------------------------------------------------------------
Ran 1 test in 0.001s

FAILED (errors=1)
Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
see log in c:\temp\testLog.txt
error: Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
builder for '/nix/store/jg3im9im3l3fwg5svvqwcx3804i910y3-python3.6-arelle-2017-08-24-2017-08-24.drv' failed with exit code 1
error: build of '/nix/store/jg3im9im3l3fwg5svvqwcx3804i910y3-python3.6-arelle-2017-08-24-2017-08-24.drv' failed
```
