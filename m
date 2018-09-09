From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-raster: fix build
Date: Sun, 09 Sep 2018 09:33:21 +0000
Message-ID: <46413.c419702737@nixpkgs.nixlore.dev>
In-Reply-To: <46413@nixpkgs.nixlore.dev>
References: <46413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46413#issuecomment-419702737
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46413&attempt_id=5a2e9ee0-e734-474c-bc65-64de4ea9866b)

Attempted: python36Packages.django-raster

Partial log (click to expand)
```
Installing collected packages: django-raster
Successfully installed django-raster-0.6
/build/django-raster-0.6
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2fz02pjrar9bsbabjvvjs6crkv4a45ms-python3.6-django-raster-0.6
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2fz02pjrar9bsbabjvvjs6crkv4a45ms-python3.6-django-raster-0.6/lib
patching script interpreter paths in /nix/store/2fz02pjrar9bsbabjvvjs6crkv4a45ms-python3.6-django-raster-0.6
checking for references to /build in /nix/store/2fz02pjrar9bsbabjvvjs6crkv4a45ms-python3.6-django-raster-0.6...
/nix/store/2fz02pjrar9bsbabjvvjs6crkv4a45ms-python3.6-django-raster-0.6
```
