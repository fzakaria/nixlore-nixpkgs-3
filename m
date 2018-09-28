From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django_2_1: 2.1 -> 2.1.1
Date: Fri, 28 Sep 2018 18:11:19 +0000
Message-ID: <47481.c425521406@nixpkgs.nixlore.dev>
In-Reply-To: <47481@nixpkgs.nixlore.dev>
References: <47481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47481#issuecomment-425521406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47481&attempt_id=e73052a0-e5eb-43dc-a3c4-dd6069ab3aa7)

Attempted: python36Packages.django_2_1, python36Packages.django-raster

Partial log (click to expand)
```
Requirement already satisfied: python-dateutil<3.0.0,>=2.1 in /nix/store/wmy1ss494ds5z0a5qixnrrn0licvahin-python3.6-python-dateutil-2.7.3/lib/python3.6/site-packages (from botocore<1.11.0,>=1.10.84->boto3>=1.7.9->django-raster==0.6) (2.7.3)
Requirement already satisfied: vine>=1.1.3 in /nix/store/6bmafd7252sdc5wfmqi0wfgki1w5srqm-python3.6-vine-1.1.4/lib/python3.6/site-packages (from amqp<3.0,>=2.1.4->kombu<5.0,>=4.2.0->celery>=4.1.0->django-raster==0.6) (1.1.4)
Requirement already satisfied: six>=1.5 in /nix/store/0sxf5mnyyzdpvcb4549b8zznzly0ma1j-python3.6-six-1.11.0/lib/python3.6/site-packages (from python-dateutil<3.0.0,>=2.1->botocore<1.11.0,>=1.10.84->boto3>=1.7.9->django-raster==0.6) (1.11.0)
Installing collected packages: django-raster
Successfully installed django-raster-0.6
/private/tmp/nix-build-python3.6-django-raster-0.6.drv-0/django-raster-0.6
post-installation fixup
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gyycch2dxnj62x9r12k2hbd56a658xxr-python3.6-django-raster-0.6/lib
patching script interpreter paths in /nix/store/gyycch2dxnj62x9r12k2hbd56a658xxr-python3.6-django-raster-0.6
```
