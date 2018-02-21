From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] papis: 0.5.2 -> 0.5.3
Date: Wed, 21 Feb 2018 01:50:10 +0000
Message-ID: <35252.c367186720@nixpkgs.nixlore.dev>
In-Reply-To: <35252@nixpkgs.nixlore.dev>
References: <35252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35252#issuecomment-367186720
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35252&attempt_id=1902ec69-9dbd-4496-a41b-7c2e8d7c6eee)

Partial log (click to expand)
```
DEBUG:downloaders:aps:[bibtex url] = http://journals.aps.org/prb/export/10.1103/PhysRevB.95.085434?type=bibtex&download=true
DEBUG:downloaders:aps:[bibtex url] = http://journals.aps.org/prb/export/10.1103/PhysRevB.95.085434?type=bibtex&download=true
------------------------------ Captured log call -------------------------------
base.py                     20 DEBUG    [url] = http://journals.aps.org/prb/abstract/10.1103/PhysRevB.95.085434
aps.py                      55 DEBUG    [bibtex url] = http://journals.aps.org/prb/export/10.1103/PhysRevB.95.085434?type=bibtex&download=true
aps.py                      55 DEBUG    [bibtex url] = http://journals.aps.org/prb/export/10.1103/PhysRevB.95.085434?type=bibtex&download=true
===================== 1 failed, 34 passed in 24.74 seconds =====================
make: *** [Makefile:302: test] Error 1
builder for '/nix/store/c6sivp9r4xyqshbqf4h2a79b1sqz65i2-papis-0.5.3.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/c6sivp9r4xyqshbqf4h2a79b1sqz65i2-papis-0.5.3.drv' failed
```
