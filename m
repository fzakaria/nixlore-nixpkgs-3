From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnix: 1.7 -> 1.7.1
Date: Mon, 23 Jul 2018 14:54:30 +0000
Message-ID: <44012.c407086586@nixpkgs.nixlore.dev>
In-Reply-To: <44012@nixpkgs.nixlore.dev>
References: <44012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44012#issuecomment-407086586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44012&attempt_id=fc161be3-7cd9-438f-923a-2ac315b3d1f3)

Attempted: vulnix

Partial log (click to expand)
```
src/vulnix/tests/test_nvd.py ..                                          [ 61%]
src/vulnix/tests/whitelist_test.py .......................               [100%]

-------------- generated xml file: /build/vulnix-1.7.1/report.xml --------------

----------- coverage: platform linux, python 3.6.6-final-0 -----------
Coverage HTML written to dir htmlcov

========================= 60 passed in 109.49 seconds ==========================
/nix/store/dps9n91pwmf9kir35hiz7pgm5d9cf1f6-vulnix-1.7.1
```
