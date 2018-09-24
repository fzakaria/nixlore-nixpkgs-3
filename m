From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py3exiv2: fix build
Date: Mon, 24 Sep 2018 12:38:30 +0000
Message-ID: <47268.c423960219@nixpkgs.nixlore.dev>
In-Reply-To: <47268@nixpkgs.nixlore.dev>
References: <47268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47268#issuecomment-423960219
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47268&attempt_id=166a4867-5c82-4b6a-a235-f6dc015e4f08)

Attempted: python3Packages.py3exiv2

The following builds were skipped because they don't evaluate on x86_64-linux: python2Packages.py3exiv2

Partial log (click to expand)
```
reading manifest template 'MANIFEST.in'
writing manifest file 'src/py3exiv2.egg-info/SOURCES.txt'
running build_ext
copying build/lib.linux-x86_64-3.6/libexiv2python.cpython-36m-x86_64-linux-gnu.so -> src

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/2a0g7vq2f85xjsn64yqwa3gyhm97spf4-python3.6-py3exiv2-0.4.0
```
