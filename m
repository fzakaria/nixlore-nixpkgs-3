From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: 19.9 -> 19.10
Date: Fri, 20 Apr 2018 14:59:07 +0000
Message-ID: <39255.c383124064@nixpkgs.nixlore.dev>
In-Reply-To: <39255@nixpkgs.nixlore.dev>
References: <39255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39255#issuecomment-383124064
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39255&attempt_id=ab57b588-2bf1-47d0-a9be-c42bd656ef55)

Attempted: python2.pkgs.face_recognition, python3.pkgs.face_recognition

Partial log (click to expand)
```
============================= test session starts ==============================
platform linux -- Python 3.6.5, pytest-3.5.0, py-1.5.3, pluggy-0.6.0
rootdir: /build/source, inifile:
collected 66 items

tools/python/test/test_array.py ..............                           [ 21%]
tools/python/test/test_global_optimization.py /nix/store/3y0wxpkxzs6yz73iw35d17qr1wp4p2i4-stdenv-linux/setup: line 1223:  2979 Segmentation fault      /nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/bin/python3.6m nix_run_setup test
builder for '/nix/store/zcijgl4nb15zkkxsamkdkqrwgvn456sy-python3.6-dlib-19.10.drv' failed with exit code 139
cannot build derivation '/nix/store/pwli43i2vxpdxznipy2lsizvb90h1qa6-python3.6-face_recognition-1.2.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/cbd3q24s3x9pr0b8lsai970z834myv4s-python2.7-face_recognition-1.2.2.drv', '/nix/store/pwli43i2vxpdxznipy2lsizvb90h1qa6-python3.6-face_recognition-1.2.2.drv' failed
```
