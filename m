From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.django_nose: 1.4.4 -> 1.4.5
Date: Wed, 24 Oct 2018 13:41:13 +0000
Message-ID: <49011.c432660622@nixpkgs.nixlore.dev>
In-Reply-To: <49011@nixpkgs.nixlore.dev>
References: <49011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49011#issuecomment-432660622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49011&attempt_id=251336de-5c32-4971-a236-cefde338a7f0)

Attempted: python36Packages.django_nose

Partial log (click to expand)
```
Processing ./django_nose-1.4.5-py2.py3-none-any.whl
Requirement already satisfied: nose>=1.2.1 in /nix/store/zx08zp64vl52jnvwgy485wx6l4q842zh-python3.6-nose-1.3.7/lib/python3.6/site-packages (from django-nose==1.4.5) (1.3.7)
Installing collected packages: django-nose
Successfully installed django-nose-1.4.5
/private/tmp/nix-build-python3.6-django-nose-1.4.5.drv-0/django-nose-1.4.5
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ih9z4h3m678bmn57y2541d2yxrg9pxcz-python3.6-django-nose-1.4.5/lib
patching script interpreter paths in /nix/store/ih9z4h3m678bmn57y2541d2yxrg9pxcz-python3.6-django-nose-1.4.5
/nix/store/ih9z4h3m678bmn57y2541d2yxrg9pxcz-python3.6-django-nose-1.4.5
```
