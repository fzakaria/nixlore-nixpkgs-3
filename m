From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.pytest-django: 3.4.3 -> 3.4.4
Date: Sun, 18 Nov 2018 20:40:07 +0000
Message-ID: <50598.c439724000@nixpkgs.nixlore.dev>
In-Reply-To: <50598@nixpkgs.nixlore.dev>
References: <50598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50598#issuecomment-439724000
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50598&attempt_id=b4632641-57f1-4549-b9d8-1e4caf7d8463)

Attempted: python2Packages.django_extensions, python3Packages.django_extensions

Partial log (click to expand)
```
django_extensions/validators.py                                          45     25    44%
-----------------------------------------------------------------------------------------
TOTAL                                                                  6872   3157    54%
Coverage HTML written to dir htmlcov


==================== 237 passed, 9 skipped in 20.59 seconds ====================
pytestcachePhase
/nix/store/y04j3jy22vb5annw4p8q4kmcbzgbwcj8-python2.7-django-extensions-2.1.3
/nix/store/sfa7kafzxz694zq2yv6bc27p0bdkn9wx-python3.6-django-extensions-2.1.3
```
