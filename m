From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simgrid: 3.20 -> 3.21
Date: Wed, 31 Oct 2018 20:18:54 +0000
Message-ID: <49547.c434833217@nixpkgs.nixlore.dev>
In-Reply-To: <49547@nixpkgs.nixlore.dev>
References: <49547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49547#issuecomment-434833217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49547&attempt_id=17dddc22-3b02-43c1-bc1f-6826fc6b5ddf)

Attempted: simgrid

Partial log (click to expand)
```

99% tests passed, 1 tests failed out of 568

Total Test time (real) = 103.38 sec

The following tests FAILED:
        535 - tesh-smpi-privatization-mmap-thread (Failed)
Errors while running CTest
builder for '/nix/store/bzgy9f28c0y3n1hmzj3k8g0bfgmcbw0k-simgrid-3.21.drv' failed with exit code 8
error: build of '/nix/store/bzgy9f28c0y3n1hmzj3k8g0bfgmcbw0k-simgrid-3.21.drv' failed
```
