From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aioimaplib: init at 0.7.13
Date: Thu, 08 Feb 2018 13:36:15 +0000
Message-ID: <34596.c364113022@nixpkgs.nixlore.dev>
In-Reply-To: <34596@nixpkgs.nixlore.dev>
References: <34596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34596#issuecomment-364113022
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34596&attempt_id=8e4f9cb6-ae53-44ad-a34e-cf545a6b3066)

Partial log (click to expand)
```
--------------------- >> end captured logging << ---------------------

----------------------------------------------------------------------
Ran 126 tests in 16.677s

FAILED (failures=1)
Test failed: <unittest.runner.TextTestResult run=126 errors=0 failures=1>
error: Test failed: <unittest.runner.TextTestResult run=126 errors=0 failures=1>
builder for '/nix/store/px76w17iaglx17qhy7nmzc82m60p4980-python3.6-aioimaplib-0.7.13.drv' failed with exit code 1
error: build of '/nix/store/px76w17iaglx17qhy7nmzc82m60p4980-python3.6-aioimaplib-0.7.13.drv' failed
```
