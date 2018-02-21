From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] papis: 0.5.2 -> 0.5.3
Date: Wed, 21 Feb 2018 01:49:19 +0000
Message-ID: <35252.c367186542@nixpkgs.nixlore.dev>
In-Reply-To: <35252@nixpkgs.nixlore.dev>
References: <35252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35252#issuecomment-367186542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35252&attempt_id=42b441ad-ece2-4d59-82ce-556091e4e98b)

Partial log (click to expand)
```
DEBUG:downloaders:aps:[bibtex url] = http://journals.aps.org/prb/export/10.1103/PhysRevB.95.085434?type=bibtex&download=true
DEBUG:downloaders:aps:[bibtex url] = http://journals.aps.org/prb/export/10.1103/PhysRevB.95.085434?type=bibtex&download=true
------------------------------ Captured log call -------------------------------
base.py                     20 DEBUG    [url] = http://journals.aps.org/prb/abstract/10.1103/PhysRevB.95.085434
aps.py                      55 DEBUG    [bibtex url] = http://journals.aps.org/prb/export/10.1103/PhysRevB.95.085434?type=bibtex&download=true
aps.py                      55 DEBUG    [bibtex url] = http://journals.aps.org/prb/export/10.1103/PhysRevB.95.085434?type=bibtex&download=true
===================== 1 failed, 34 passed in 3.90 seconds ======================
make: *** [Makefile:302: test] Error 1
builder for ‘/nix/store/qwmsr4r6slp6hiv0r1zp9l5lmvllwcq5-papis-0.5.3.drv’ failed with exit code 2
error: build of ‘/nix/store/qwmsr4r6slp6hiv0r1zp9l5lmvllwcq5-papis-0.5.3.drv’ failed
```
