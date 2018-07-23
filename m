From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnix: 1.7 -> 1.7.1
Date: Mon, 23 Jul 2018 13:56:20 +0000
Message-ID: <44012.c407066559@nixpkgs.nixlore.dev>
In-Reply-To: <44012@nixpkgs.nixlore.dev>
References: <44012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44012#issuecomment-407066559
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44012&attempt_id=8d3089a0-c721-4119-8382-d658a548eac6)

Attempted: vulnix

Partial log (click to expand)
```
src/vulnix/tests/test_nvd.py ..                                          [ 61%]
src/vulnix/tests/whitelist_test.py .......................               [100%]

-------------- generated xml file: /build/vulnix-1.7.1/report.xml --------------

----------- coverage: platform linux, python 3.6.6-final-0 -----------
Coverage HTML written to dir htmlcov

========================== 60 passed in 48.51 seconds ==========================
/nix/store/wmxihr012926na2nbds33d2a7z4src56-vulnix-1.7.1
```
