From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update simgrid 3.19.1 -> 3.20 + parallel tests + enable darwin
Date: Thu, 16 Aug 2018 01:04:41 +0000
Message-ID: <42721.c413388738@nixpkgs.nixlore.dev>
In-Reply-To: <42721@nixpkgs.nixlore.dev>
References: <42721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42721#issuecomment-413388738
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42721&attempt_id=ddd45d08-ed26-4a32-bfb4-49e95fb13659)

Attempted: simgrid

Partial log (click to expand)
```

Total Test time (real) =  82.04 sec

The following tests FAILED:
        519 - tesh-smpi-privatization-mmap-thread (Failed)
        520 - tesh-smpi-privatization-mmap-raw (Failed)
        521 - tesh-smpi-privatization-mmap-boost (Failed)
Errors while running CTest
builder for '/nix/store/85zqmg2fxgpi3p9ynmp212h2g2scly34-simgrid-3.20.drv' failed with exit code 8
error: build of '/nix/store/85zqmg2fxgpi3p9ynmp212h2g2scly34-simgrid-3.20.drv' failed
```
