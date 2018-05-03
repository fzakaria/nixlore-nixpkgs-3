From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnix: 1.6.1 -> 1.6.3
Date: Thu, 03 May 2018 11:00:40 +0000
Message-ID: <39912.c386258873@nixpkgs.nixlore.dev>
In-Reply-To: <39912@nixpkgs.nixlore.dev>
References: <39912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39912#issuecomment-386258873
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39912&attempt_id=0ea5cd94-8c13-40c0-a0f1-860c45168602)

Attempted: vulnix

Partial log (click to expand)
```
src/vulnix/tests/test_nvd.py ..                                          [ 56%]
src/vulnix/tests/whitelist_test.py .....................                 [100%]

-------------- generated xml file: /build/vulnix-1.6.3/report.xml --------------

----------- coverage: platform linux, python 3.6.5-final-0 -----------
Coverage HTML written to dir htmlcov

========================= 48 passed in 180.32 seconds ==========================
/nix/store/b1ybxljg5pamp7zgngz68m9xdzf47ms8-vulnix-1.6.3
```
