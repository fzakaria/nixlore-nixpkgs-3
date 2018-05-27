From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.clustershell: init at 1.8
Date: Sun, 27 May 2018 18:13:19 +0000
Message-ID: <40959.c392352066@nixpkgs.nixlore.dev>
In-Reply-To: <40959@nixpkgs.nixlore.dev>
References: <40959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40959#issuecomment-392352066
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40959&attempt_id=d66244c1-69fd-460b-b380-182ddb33674c)

Attempted: python2.pkgs.clustershell, python3.pkgs.clustershell

Partial log (click to expand)
```
  File "/build/ClusterShell-1.8/tests/WorkerExecTest.py", line 52, in test_timeout
    self.assertEqual(task_self().num_timeout(), 2)
AssertionError: 1 != 2

----------------------------------------------------------------------
Ran 485 tests in 223.754s

FAILED (failures=8)
builder for '/nix/store/0ik7v2z2l2522nzji944zqkmiy5ypjpm-python2.7-ClusterShell-1.8.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/0ik7v2z2l2522nzji944zqkmiy5ypjpm-python2.7-ClusterShell-1.8.drv', '/nix/store/x5ngjfwdkzp50k27aczgy8d6i9xj7mrw-python3.6-ClusterShell-1.8.drv' failed
```
