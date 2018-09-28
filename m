From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django_2_1: 2.1 -> 2.1.1
Date: Fri, 28 Sep 2018 18:11:47 +0000
Message-ID: <47481.c425521547@nixpkgs.nixlore.dev>
In-Reply-To: <47481@nixpkgs.nixlore.dev>
References: <47481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47481#issuecomment-425521547
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47481&attempt_id=d5b09578-c1ac-4a6e-881c-434c08cfec04)

Attempted: python36Packages.django_2_1, python36Packages.django-raster

Partial log (click to expand)
```
Requirement already satisfied: six>=1.5 in /nix/store/ihs73mm4b5czchb3vvrifr46m0vkb059-python3.6-six-1.11.0/lib/python3.6/site-packages (from python-dateutil<3.0.0,>=2.1->botocore<1.11.0,>=1.10.84->boto3>=1.7.9->django-raster==0.6) (1.11.0)
Installing collected packages: django-raster
Successfully installed django-raster-0.6
/build/django-raster-0.6
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w0xmlfs86v26b8pa2p6876mxf8zds5fw-python3.6-django-raster-0.6
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w0xmlfs86v26b8pa2p6876mxf8zds5fw-python3.6-django-raster-0.6/lib
patching script interpreter paths in /nix/store/w0xmlfs86v26b8pa2p6876mxf8zds5fw-python3.6-django-raster-0.6
checking for references to /build in /nix/store/w0xmlfs86v26b8pa2p6876mxf8zds5fw-python3.6-django-raster-0.6...
```
