From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnix: 1.4.0 -> 1.6.1
Date: Sat, 21 Apr 2018 11:12:23 +0000
Message-ID: <39236.c383285838@nixpkgs.nixlore.dev>
In-Reply-To: <39236@nixpkgs.nixlore.dev>
References: <39236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39236#issuecomment-383285838
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39236&attempt_id=0f3b5d3c-5872-46e6-a20b-76541117a187)

Attempted: vulnix

Partial log (click to expand)
```
src/vulnix/tests/test_nvd.py .                                           [ 45%]
src/vulnix/tests/whitelist_test.py ..................                    [100%]

-------------- generated xml file: /build/vulnix-1.6.1/report.xml --------------

----------- coverage: platform linux, python 3.6.5-final-0 -----------
Coverage HTML written to dir htmlcov

========================= 33 passed in 102.68 seconds ==========================
/nix/store/0nvwybm8sr468g8dggzlbmlr0y8zfbf8-vulnix-1.6.1
```
