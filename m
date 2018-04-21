From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnix: 1.4.0 -> 1.6.1
Date: Sat, 21 Apr 2018 11:07:16 +0000
Message-ID: <39236.c383285579@nixpkgs.nixlore.dev>
In-Reply-To: <39236@nixpkgs.nixlore.dev>
References: <39236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39236#issuecomment-383285579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39236&attempt_id=9eb5bdc5-3828-471d-88ef-fcfbc030f7e7)

Attempted: vulnix

Partial log (click to expand)
```
src/vulnix/tests/test_nvd.py .                                           [ 45%]
src/vulnix/tests/whitelist_test.py ..................                    [100%]

-------------- generated xml file: /build/vulnix-1.6.1/report.xml --------------

----------- coverage: platform linux, python 3.6.5-final-0 -----------
Coverage HTML written to dir htmlcov

========================== 33 passed in 3.81 seconds ===========================
/nix/store/p6aazvgjbls422dl21gf4s9ijvdcjq6r-vulnix-1.6.1
```
