From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.clustershell: init at 1.8
Date: Sun, 27 May 2018 18:11:22 +0000
Message-ID: <40959.c392351967@nixpkgs.nixlore.dev>
In-Reply-To: <40959@nixpkgs.nixlore.dev>
References: <40959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40959#issuecomment-392351967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40959&attempt_id=49ca7edd-29e6-4408-96af-d522a2a324c1)

Attempted: python2.pkgs.clustershell, python3.pkgs.clustershell

Partial log (click to expand)
```
  File "/build/ClusterShell-1.8/tests/WorkerExecTest.py", line 52, in test_timeout
    self.assertEqual(task_self().num_timeout(), 2)
AssertionError: 1 != 2

----------------------------------------------------------------------
Ran 485 tests in 86.904s

FAILED (failures=7)
builder for '/nix/store/5qv2siay0gmh9yb1walmab3q0b2nsx78-python3.6-ClusterShell-1.8.drv' failed with exit code 1
error: build of '/nix/store/5qv2siay0gmh9yb1walmab3q0b2nsx78-python3.6-ClusterShell-1.8.drv', '/nix/store/68r3cpqa13ipw9r5njdkq6140nw76yfh-python2.7-ClusterShell-1.8.drv' failed
```
