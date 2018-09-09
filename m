From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-raster: fix build
Date: Sun, 09 Sep 2018 09:33:03 +0000
Message-ID: <46413.c419702720@nixpkgs.nixlore.dev>
In-Reply-To: <46413@nixpkgs.nixlore.dev>
References: <46413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46413#issuecomment-419702720
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46413&attempt_id=071d9e1f-5352-4724-aba3-e96c3aa11878)

Attempted: python36Packages.django-raster

Partial log (click to expand)
```
Requirement already satisfied: vine>=1.1.3 in /nix/store/27nzc9wzdlb485avwp62nd8xif6f3j7k-python3.6-vine-1.1.4/lib/python3.6/site-packages (from amqp<3.0,>=2.1.4->kombu<5.0,>=4.2.0->celery>=4.1.0->django-raster==0.6) (1.1.4)
Requirement already satisfied: six>=1.5 in /nix/store/lzq4ax4glj09dvnipwslav7fxvggcq4s-python3.6-six-1.11.0/lib/python3.6/site-packages (from python-dateutil<3.0.0,>=2.1->botocore<1.11.0,>=1.10.84->boto3>=1.7.9->django-raster==0.6) (1.11.0)
Installing collected packages: django-raster
Successfully installed django-raster-0.6
/private/tmp/nix-build-python3.6-django-raster-0.6.drv-0/django-raster-0.6
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wmvzf50gcaqxlh4q9z7c04iws8cksllg-python3.6-django-raster-0.6/lib
patching script interpreter paths in /nix/store/wmvzf50gcaqxlh4q9z7c04iws8cksllg-python3.6-django-raster-0.6
/nix/store/wmvzf50gcaqxlh4q9z7c04iws8cksllg-python3.6-django-raster-0.6
```
