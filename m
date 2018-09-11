From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.distributed: 1.15.1 -> 1.22.1
Date: Tue, 11 Sep 2018 20:18:45 +0000
Message-ID: <44657.c420411056@nixpkgs.nixlore.dev>
In-Reply-To: <44657@nixpkgs.nixlore.dev>
References: <44657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44657#issuecomment-420411056
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44657&attempt_id=cdb330b0-bac2-4ccb-9cc6-750f18521b24)

Attempted: python2.pkgs.distributed, python3.pkgs.distributed, python2.pkgs.joblib, python3.pkgs.joblib

Partial log (click to expand)
```
3.04s call     distributed/deploy/tests/test_adaptive.py::test_worker_keys
3.00s call     distributed/deploy/tests/test_local.py::test_silent_startup
2.98s call     distributed/tests/test_client_executor.py::test_cancellation
2.63s call     distributed/tests/test_profile.py::test_basic
2.51s call     distributed/tests/test_failed_workers.py::test_restart_sync_no_center
2.37s call     distributed/tests/test_failed_workers.py::test_restart_sync
2.36s call     distributed/diagnostics/tests/test_progress.py::test_AllProgress
== 1 failed, 1051 passed, 114 skipped, 5 xfailed, 4 xpassed in 434.46 seconds ==
builder for '/nix/store/84m9s23yl37v3kwl8xzcks03x74sc6ix-python3.6-distributed-1.22.1.drv' failed with exit code 1
error: build of '/nix/store/84m9s23yl37v3kwl8xzcks03x74sc6ix-python3.6-distributed-1.22.1.drv', '/nix/store/fmmqhlivdvpqzif035d70awqqilqnfm1-python2.7-distributed-1.22.1.drv', '/nix/store/iwxnw0vy2g76f9h1qrvkfcyrwpsh60mf-python2.7-joblib-0.12.4.drv' failed
```
