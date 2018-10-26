From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.djangorestframework: 3.8.2 -> 3.9.0
Date: Fri, 26 Oct 2018 17:58:36 +0000
Message-ID: <49172.c433493027@nixpkgs.nixlore.dev>
In-Reply-To: <49172@nixpkgs.nixlore.dev>
References: <49172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49172#issuecomment-433493027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49172&attempt_id=ba5fc488-d9b0-46d7-a00c-c890593e44d2)

Attempted: python36Packages.djangorestframework

Partial log (click to expand)
```
Processing ./djangorestframework-3.9.0-py2.py3-none-any.whl
Installing collected packages: djangorestframework
Successfully installed djangorestframework-3.9.0
/build/djangorestframework-3.9.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3wi5xmh1hgv06pk9z72b1rd15055ad7m-python3.6-djangorestframework-3.9.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3wi5xmh1hgv06pk9z72b1rd15055ad7m-python3.6-djangorestframework-3.9.0/lib
patching script interpreter paths in /nix/store/3wi5xmh1hgv06pk9z72b1rd15055ad7m-python3.6-djangorestframework-3.9.0
checking for references to /build in /nix/store/3wi5xmh1hgv06pk9z72b1rd15055ad7m-python3.6-djangorestframework-3.9.0...
```
