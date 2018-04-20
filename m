From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: 19.9 -> 19.10
Date: Fri, 20 Apr 2018 15:31:38 +0000
Message-ID: <39255.c383133968@nixpkgs.nixlore.dev>
In-Reply-To: <39255@nixpkgs.nixlore.dev>
References: <39255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39255#issuecomment-383133968
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39255&attempt_id=637f8418-cfb5-48a2-a942-a27c25618d69)

Attempted: python2.pkgs.face_recognition, python3.pkgs.face_recognition

Partial log (click to expand)
```
============================= test session starts ==============================
platform linux2 -- Python 2.7.14, pytest-3.5.0, py-1.5.3, pluggy-0.6.0
rootdir: /build/source, inifile:
collected 66 items

tools/python/test/test_array.py ..............                           [ 21%]
tools/python/test/test_global_optimization.py /nix/store/9vknvj1gnbd2mbci7sw07cy1lgyxxy02-stdenv-linux/setup: line 1223:  3061 Segmentation fault      /nix/store/pmsj5p5hj9ylj9lnpd0n1vr37m6kl4sa-python-2.7.14/bin/python2.7 nix_run_setup test
builder for '/nix/store/kchjrpkz2gjy1ng23gxrvhnr7agzhxl4-python2.7-dlib-19.10.drv' failed with exit code 139
cannot build derivation '/nix/store/qym3z680adk3h6mqag5ipykdjqmffk1z-python2.7-face_recognition-1.2.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/qmqa6zrak1r4rxgw58w0hffwklkb1ncp-python3.6-face_recognition-1.2.2.drv', '/nix/store/qym3z680adk3h6mqag5ipykdjqmffk1z-python2.7-face_recognition-1.2.2.drv' failed
```
