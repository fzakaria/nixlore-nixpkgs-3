From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-raster: fix build
Date: Sun, 09 Sep 2018 09:32:50 +0000
Message-ID: <46413.c419702704@nixpkgs.nixlore.dev>
In-Reply-To: <46413@nixpkgs.nixlore.dev>
References: <46413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46413#issuecomment-419702704
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46413&attempt_id=963aab50-f90f-4b76-8fe5-35176a5f5ce5)

Attempted: python36Packages.django-raster

Partial log (click to expand)
```
Installing collected packages: django-raster
Successfully installed django-raster-0.6
/build/django-raster-0.6
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8rf9ixqg55mja5haq7lggxk42xw70kgf-python3.6-django-raster-0.6
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8rf9ixqg55mja5haq7lggxk42xw70kgf-python3.6-django-raster-0.6/lib
patching script interpreter paths in /nix/store/8rf9ixqg55mja5haq7lggxk42xw70kgf-python3.6-django-raster-0.6
checking for references to /build in /nix/store/8rf9ixqg55mja5haq7lggxk42xw70kgf-python3.6-django-raster-0.6...
/nix/store/8rf9ixqg55mja5haq7lggxk42xw70kgf-python3.6-django-raster-0.6
```
