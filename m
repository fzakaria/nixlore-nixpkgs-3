From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rofi: 1.4.2 -> 1.5.0
Date: Wed, 14 Feb 2018 18:48:48 +0000
Message-ID: <34519.c365706347@nixpkgs.nixlore.dev>
In-Reply-To: <34519@nixpkgs.nixlore.dev>
References: <34519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34519#issuecomment-365706347
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34519&attempt_id=ec765cdf-2a83-4930-a2b5-52bfcf2609de)

Partial log (click to expand)
```
============================================================================
make[3]: *** [Makefile:4495: test-suite.log] Error 1
make[3]: Leaving directory '/tmp/nix-build-rofi-1.5.0.drv-0/rofi-1.5.0'
make[2]: *** [Makefile:4603: check-TESTS] Error 2
make[2]: Leaving directory '/tmp/nix-build-rofi-1.5.0.drv-0/rofi-1.5.0'
make[1]: *** [Makefile:4883: check-am] Error 2
make[1]: Leaving directory '/tmp/nix-build-rofi-1.5.0.drv-0/rofi-1.5.0'
make: *** [Makefile:4885: check] Error 2
builder for ‘/nix/store/2aqdv5fy9razqym1qx5xy9033ml0nzrm-rofi-1.5.0.drv’ failed with exit code 2
error: build of ‘/nix/store/2aqdv5fy9razqym1qx5xy9033ml0nzrm-rofi-1.5.0.drv’ failed
```
