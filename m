From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.django_extensions: 2.0.7 -> 2.1.3
Date: Wed, 24 Oct 2018 16:08:05 +0000
Message-ID: <49036.c432721885@nixpkgs.nixlore.dev>
In-Reply-To: <49036@nixpkgs.nixlore.dev>
References: <49036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49036#issuecomment-432721885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49036&attempt_id=46abb6d4-1530-49b5-a84e-5789f8644f55)

Attempted: python36Packages.django_extensions

Partial log (click to expand)
```
django_extensions/utils/dia2django.py                                   142    129     9%
django_extensions/utils/text.py                                          19      4    79%
django_extensions/validators.py                                          45     25    44%
-----------------------------------------------------------------------------------------
TOTAL                                                                  6872   3157    54%
Coverage HTML written to dir htmlcov


==================== 237 passed, 9 skipped in 10.45 seconds ====================
pytestcachePhase
```
