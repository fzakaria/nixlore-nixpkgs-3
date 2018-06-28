From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update simgrid 3.19.1 -> 3.20 + parallel tests + enable darwin
Date: Thu, 28 Jun 2018 09:34:28 +0000
Message-ID: <42721.c400974784@nixpkgs.nixlore.dev>
In-Reply-To: <42721@nixpkgs.nixlore.dev>
References: <42721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42721#issuecomment-400974784
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42721&attempt_id=42c79f13-10f0-4cf3-b1fc-f0505699a6b9)

Attempted: simgrid

Partial log (click to expand)
```

Total Test time (real) = 100.29 sec

The following tests FAILED:
        519 - tesh-smpi-privatization-mmap-thread (Failed)
        520 - tesh-smpi-privatization-mmap-raw (Failed)
        521 - tesh-smpi-privatization-mmap-boost (Failed)
Errors while running CTest
builder for '/nix/store/ikc06nzamv2m4q0klrgg439ar00y2xvi-simgrid-3.20.drv' failed with exit code 8
[31;1merror:[0m build of '/nix/store/ikc06nzamv2m4q0klrgg439ar00y2xvi-simgrid-3.20.drv' failed
```
