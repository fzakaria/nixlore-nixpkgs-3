From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py3exiv2: fix build
Date: Mon, 24 Sep 2018 12:51:09 +0000
Message-ID: <47268.c423963565@nixpkgs.nixlore.dev>
In-Reply-To: <47268@nixpkgs.nixlore.dev>
References: <47268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47268#issuecomment-423963565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47268&attempt_id=ffeb06d2-60b5-4045-8e00-694c2d1f3f99)

Attempted: python3Packages.py3exiv2

The following builds were skipped because they don't evaluate on aarch64-linux: python2Packages.py3exiv2

Partial log (click to expand)
```
reading manifest template 'MANIFEST.in'
writing manifest file 'src/py3exiv2.egg-info/SOURCES.txt'
running build_ext
copying build/lib.linux-aarch64-3.6/libexiv2python.cpython-36m-aarch64-linux-gnu.so -> src

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/wh9cxmm7yr5p33829iij3sqay3r9c0dr-python3.6-py3exiv2-0.4.0
```
