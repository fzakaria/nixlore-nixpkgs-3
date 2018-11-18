From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.django_nose: 1.4.5 -> 1.4.6
Date: Sun, 18 Nov 2018 19:51:36 +0000
Message-ID: <50619.c439720410@nixpkgs.nixlore.dev>
In-Reply-To: <50619@nixpkgs.nixlore.dev>
References: <50619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50619#issuecomment-439720410
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50619&attempt_id=4119100f-2df3-4a6e-8c2d-066a4aad1e98)

Attempted: python36Packages.django_nose

Partial log (click to expand)
```
Processing ./django_nose-1.4.6-py2.py3-none-any.whl
Requirement already satisfied: nose>=1.2.1 in /nix/store/zx08zp64vl52jnvwgy485wx6l4q842zh-python3.6-nose-1.3.7/lib/python3.6/site-packages (from django-nose==1.4.6) (1.3.7)
Installing collected packages: django-nose
Successfully installed django-nose-1.4.6
/private/tmp/nix-build-python3.6-django-nose-1.4.6.drv-0/django-nose-1.4.6
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1adpwdbzy6744bph3q83kqmfj4d4h56v-python3.6-django-nose-1.4.6/lib
patching script interpreter paths in /nix/store/1adpwdbzy6744bph3q83kqmfj4d4h56v-python3.6-django-nose-1.4.6
/nix/store/1adpwdbzy6744bph3q83kqmfj4d4h56v-python3.6-django-nose-1.4.6
```
