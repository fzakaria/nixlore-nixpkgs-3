From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.django_extensions: 2.0.7 -> 2.1.3
Date: Wed, 24 Oct 2018 16:06:25 +0000
Message-ID: <49036.c432721247@nixpkgs.nixlore.dev>
In-Reply-To: <49036@nixpkgs.nixlore.dev>
References: <49036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49036#issuecomment-432721247
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49036&attempt_id=4e4fb4c5-6d63-41c8-8fba-ea7e6ebeeeaf)

Attempted: python36Packages.django_extensions

Partial log (click to expand)
```
django_extensions/utils/text.py                                          19      4    79%
django_extensions/validators.py                                          45     25    44%
-----------------------------------------------------------------------------------------
TOTAL                                                                  6872   3157    54%
Coverage HTML written to dir htmlcov


==================== 237 passed, 9 skipped in 19.49 seconds ====================
pytestcachePhase
/nix/store/1x4palbgpaszps45hv2hzbi3id7j3nwy-python3.6-django-extensions-2.1.3
```
