From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py3exiv2: fix build
Date: Mon, 24 Sep 2018 12:37:43 +0000
Message-ID: <47268.c423960014@nixpkgs.nixlore.dev>
In-Reply-To: <47268@nixpkgs.nixlore.dev>
References: <47268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47268#issuecomment-423960014
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47268&attempt_id=5f5f7847-bfe8-44ac-bae8-7a7cbdda39e1)

Attempted: python3Packages.py3exiv2

The following builds were skipped because they don't evaluate on x86_64-darwin: python2Packages.py3exiv2

Partial log (click to expand)
```
reading manifest template 'MANIFEST.in'
writing manifest file 'src/py3exiv2.egg-info/SOURCES.txt'
running build_ext
copying build/lib.macosx-10.6-x86_64-3.6/libexiv2python.cpython-36m-darwin.so -> src

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/rzwdhnsiac7k1794lsv4srwxjmcinx0i-python3.6-py3exiv2-0.4.0
```
