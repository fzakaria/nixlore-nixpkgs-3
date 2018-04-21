From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnix: 1.4.0 -> 1.6.1
Date: Sat, 21 Apr 2018 11:12:33 +0000
Message-ID: <39236.c383285847@nixpkgs.nixlore.dev>
In-Reply-To: <39236@nixpkgs.nixlore.dev>
References: <39236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39236#issuecomment-383285847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39236&attempt_id=c2c04a39-10be-4a6a-a32e-de4f7b797387)

Attempted: vulnix

Partial log (click to expand)
```
src/vulnix/tests/test_nvd.py .                                           [ 45%]
src/vulnix/tests/whitelist_test.py ..................                    [100%]

 generated xml file: /private/tmp/nix-build-vulnix-1.6.1.drv-0/vulnix-1.6.1/report.xml

---------- coverage: platform darwin, python 3.6.5-final-0 -----------
Coverage HTML written to dir htmlcov

========================== 33 passed in 3.98 seconds ===========================
/nix/store/3y8pph020v47drsn2n1yqd7bgap4pyc6-vulnix-1.6.1
```
