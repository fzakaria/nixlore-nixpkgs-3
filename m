From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.pytest-django: 3.4.3 -> 3.4.4
Date: Sun, 18 Nov 2018 20:41:01 +0000
Message-ID: <50598.c439724061@nixpkgs.nixlore.dev>
In-Reply-To: <50598@nixpkgs.nixlore.dev>
References: <50598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50598#issuecomment-439724061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50598&attempt_id=8e4f894d-d244-4f67-8b4c-2979d5418ebc)

Attempted: python2Packages.django_extensions, python3Packages.django_extensions

Partial log (click to expand)
```
-----------------------------------------------------------------------------------------
TOTAL                                                                  6872   3154    54%
Coverage HTML written to dir htmlcov

/nix/store/9y4r2h5nsz0n3ql7byhi27fnh80y5fd0-python2.7-django-extensions-2.1.3

=================== 236 passed, 10 skipped in 15.60 seconds ====================
pytestcachePhase
/nix/store/cx0g1j9fy34c912g2xqm7z0jjzdsmz5d-python3.6-django-extensions-2.1.3
cannot link '/nix/store/.links/0ra0w63fay92mprk6vib04q5xqlbns87i1h5wwi2zffgh2l7b074' to '/nix/store/9y4r2h5nsz0n3ql7byhi27fnh80y5fd0-python2.7-django-extensions-2.1.3/lib/python2.7/site-packages/django_extensions/management/commands/reset_db.pyc': No space left on device
```
