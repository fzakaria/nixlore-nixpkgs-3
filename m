From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.django_environ: 0.4.0 -> 0.4.4
Date: Wed, 24 Oct 2018 16:47:50 +0000
Message-ID: <49045.c432737099@nixpkgs.nixlore.dev>
In-Reply-To: <49045@nixpkgs.nixlore.dev>
References: <49045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49045#issuecomment-432737099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49045&attempt_id=553ae8d1-e4c9-42f3-b6c1-3464d78532ef)

Attempted: python36Packages.django_environ

Partial log (click to expand)
```
Installing collected packages: django-environ
Successfully installed django-environ-0.4.4
/build/django-environ-0.4.4
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fx852ybb5fkmdp7g6dkckk8xxsxkx6f9-python3.6-django-environ-0.4.4
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fx852ybb5fkmdp7g6dkckk8xxsxkx6f9-python3.6-django-environ-0.4.4/lib
patching script interpreter paths in /nix/store/fx852ybb5fkmdp7g6dkckk8xxsxkx6f9-python3.6-django-environ-0.4.4
checking for references to /build in /nix/store/fx852ybb5fkmdp7g6dkckk8xxsxkx6f9-python3.6-django-environ-0.4.4...
/nix/store/fx852ybb5fkmdp7g6dkckk8xxsxkx6f9-python3.6-django-environ-0.4.4
```
