From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyschedule: init at 0.2.17
Date: Tue, 20 Mar 2018 12:23:56 +0000
Message-ID: <37371.c374578517@nixpkgs.nixlore.dev>
In-Reply-To: <37371@nixpkgs.nixlore.dev>
References: <37371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37371#issuecomment-374578517
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37371&attempt_id=bee38077-e632-4f5e-8380-50d52e1cae79)

Attempted: python2.pkgs.pyschedule, python3.pkgs.pyschedule

Partial log (click to expand)
```


----------------------------------------------------------------------
Ran 1 test in 0.001s

FAILED (errors=1)
Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
builder for '/nix/store/cwi7dirdadhr5mn68pwc1fbmv36sh3pb-python3.6-pyschedule-0.2.17.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/cwi7dirdadhr5mn68pwc1fbmv36sh3pb-python3.6-pyschedule-0.2.17.drv' failed
```
