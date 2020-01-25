From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] range-v3: Fix the AArch64 build by disabling the tests
Date: Sat, 25 Jan 2020 00:53:30 +0000
Message-ID: <78447.c578357486@nixpkgs.nixlore.dev>
In-Reply-To: <78447@nixpkgs.nixlore.dev>
References: <78447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78447#issuecomment-578357486
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
running tests
check flags: -j64 -l64 SHELL=/nix/store/q4116dsmdsab1wgnzdknlpfmxsx897cn-bash-4.4-p23/bin/bash VERBOSE=y test
make: *** No rule to make target 'test'.  Stop.
builder for '/nix/store/vg4d0qp130mx6gfxj1599vbff58iksyf-range-v3-0.10.0.drv' failed with exit code 2
error: build of '/nix/store/vg4d0qp130mx6gfxj1599vbff58iksyf-range-v3-0.10.0.drv' failed
```
Okay, doCheck should be disabled too
