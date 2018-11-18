From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.pytest-django: 3.4.3 -> 3.4.4
Date: Sun, 18 Nov 2018 15:23:19 +0000
Message-ID: <50598.c439700830@nixpkgs.nixlore.dev>
In-Reply-To: <50598@nixpkgs.nixlore.dev>
References: <50598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50598#issuecomment-439700830
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50598&attempt_id=2d72eb0e-04da-4a33-8b98-861619cb7d56)

Attempted: python36Packages.pytest-django

Partial log (click to expand)
```
Requirement already satisfied: more-itertools>=4.0.0 in /nix/store/5grda0zvlcjl4lif3wg4y3wjh8ydglqx-python3.6-more-itertools-4.3.0/lib/python3.6/site-packages (from pytest>=3.6->pytest-django==3.4.4) (4.3.0)
Installing collected packages: pytest-django
Successfully installed pytest-django-3.4.4
/private/tmp/nix-build-python3.6-pytest-django-3.4.4.drv-0/pytest-django-3.4.4
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/x5f2qb6x7f34zgavsxbww54flcg7jjh0-python3.6-pytest-django-3.4.4/lib
patching script interpreter paths in /nix/store/x5f2qb6x7f34zgavsxbww54flcg7jjh0-python3.6-pytest-django-3.4.4
pytestcachePhase
/nix/store/x5f2qb6x7f34zgavsxbww54flcg7jjh0-python3.6-pytest-django-3.4.4
```
