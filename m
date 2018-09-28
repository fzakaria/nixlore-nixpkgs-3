From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django_2_1: 2.1 -> 2.1.1
Date: Fri, 28 Sep 2018 18:13:08 +0000
Message-ID: <47481.c425521883@nixpkgs.nixlore.dev>
In-Reply-To: <47481@nixpkgs.nixlore.dev>
References: <47481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47481#issuecomment-425521883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47481&attempt_id=63e1650d-96c8-49eb-b576-aa4d0d21d3d5)

Attempted: python36Packages.django_2_1, python36Packages.django-raster

Partial log (click to expand)
```
Requirement already satisfied: vine>=1.1.3 in /nix/store/2zmaaxlgwdha43vsry6lsg9mqscbfs2s-python3.6-vine-1.1.4/lib/python3.6/site-packages (from amqp<3.0,>=2.1.4->kombu<5.0,>=4.2.0->celery>=4.1.0->django-raster==0.6) (1.1.4)
Installing collected packages: django-raster
Successfully installed django-raster-0.6
/build/django-raster-0.6
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/iy4wm6nycq7p6058xx7n9q4ar15sy2il-python3.6-django-raster-0.6
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iy4wm6nycq7p6058xx7n9q4ar15sy2il-python3.6-django-raster-0.6/lib
patching script interpreter paths in /nix/store/iy4wm6nycq7p6058xx7n9q4ar15sy2il-python3.6-django-raster-0.6
checking for references to /build in /nix/store/iy4wm6nycq7p6058xx7n9q4ar15sy2il-python3.6-django-raster-0.6...
```
