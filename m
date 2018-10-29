From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python36Packages.django_classytags: 0.6.1 -> 0.8.0
Date: Mon, 29 Oct 2018 22:58:26 +0000
Message-ID: <49003.c434111619@nixpkgs.nixlore.dev>
In-Reply-To: <49003@nixpkgs.nixlore.dev>
References: <49003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49003#issuecomment-434111619
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49003&attempt_id=488fcb2a-5ecb-4c49-9ac8-fc78a76dda25)

Attempted: python36Packages.django_classytags

Partial log (click to expand)
```
Requirement already satisfied: Django>1.3 in /nix/store/b6g5wsgqigbv2gcnir4x2g3i9pv343m4-python3.6-Django-1.11.16/lib/python3.6/site-packages (from django-classy-tags==0.8.0) (1.11.16)
Requirement already satisfied: pytz in /nix/store/9hns3297dvdf7yxg5fp7xk8pyyk4fxbc-python3.6-pytz-2018.5/lib/python3.6/site-packages (from Django>1.3->django-classy-tags==0.8.0) (2018.5)
Installing collected packages: django-classy-tags
Successfully installed django-classy-tags-0.8.0
/private/tmp/nix-build-python3.6-django-classy-tags-0.8.0.drv-0/django-classy-tags-0.8.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7hj39hihm52awvypzhni3fi82q7wn2q2-python3.6-django-classy-tags-0.8.0/lib
patching script interpreter paths in /nix/store/7hj39hihm52awvypzhni3fi82q7wn2q2-python3.6-django-classy-tags-0.8.0
/nix/store/7hj39hihm52awvypzhni3fi82q7wn2q2-python3.6-django-classy-tags-0.8.0
```
