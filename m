From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.django_environ: 0.4.0 -> 0.4.4
Date: Wed, 24 Oct 2018 16:47:51 +0000
Message-ID: <49045.c432737108@nixpkgs.nixlore.dev>
In-Reply-To: <49045@nixpkgs.nixlore.dev>
References: <49045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49045#issuecomment-432737108
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49045&attempt_id=07671b0a-27c9-4c13-a829-1fb689a1c5c0)

Attempted: python36Packages.django_environ

Partial log (click to expand)
```
Requirement already satisfied: six in /nix/store/3amg4b41sqz4vjfqyzsbrm8gmqr6skj0-python3.6-six-1.11.0/lib/python3.6/site-packages (from django-environ==0.4.4) (1.11.0)
Requirement already satisfied: pytz in /nix/store/9hns3297dvdf7yxg5fp7xk8pyyk4fxbc-python3.6-pytz-2018.5/lib/python3.6/site-packages (from django->django-environ==0.4.4) (2018.5)
Installing collected packages: django-environ
Successfully installed django-environ-0.4.4
/private/tmp/nix-build-python3.6-django-environ-0.4.4.drv-0/django-environ-0.4.4
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6llbk6qbkx82l3fhxa6bxssy8zvf53jr-python3.6-django-environ-0.4.4/lib
patching script interpreter paths in /nix/store/6llbk6qbkx82l3fhxa6bxssy8zvf53jr-python3.6-django-environ-0.4.4
/nix/store/6llbk6qbkx82l3fhxa6bxssy8zvf53jr-python3.6-django-environ-0.4.4
```
