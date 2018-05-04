From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.supervise_api: 0.4.0 -> 0.5.3
Date: Fri, 04 May 2018 13:44:40 +0000
Message-ID: <39931.c386605758@nixpkgs.nixlore.dev>
In-Reply-To: <39931@nixpkgs.nixlore.dev>
References: <39931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39931#issuecomment-386605758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39931&attempt_id=aba6e8c3-7cdc-4d03-b9e3-83446ee4f385)

Attempted: python2.pkgs.supervise_api, python3.pkgs.supervise_api

Partial log (click to expand)
```
test_pathlib_sigchld_sigign (supervise_api.tests.test_supervise.TestSupervise) ... ok
test_relpath (supervise_api.tests.test_supervise.TestSupervise) ... ok
test_setsid (supervise_api.tests.test_supervise.TestSupervise) ... ok
test_setsid_and_nohup (supervise_api.tests.test_supervise.TestSupervise) ... ok

----------------------------------------------------------------------
Ran 18 tests in 0.107s

OK
error: build of '/nix/store/bc5ys2ym9xyhgf10r44fl7spzw7cx25y-python2.7-supervise_api-0.5.2.drv' failed
```
