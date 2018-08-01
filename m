From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tesseract: split outputs
Date: Wed, 01 Aug 2018 20:37:22 +0000
Message-ID: <43973.c409713946@nixpkgs.nixlore.dev>
In-Reply-To: <43973@nixpkgs.nixlore.dev>
References: <43973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43973#issuecomment-409713946
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43973&attempt_id=68cd493f-c8bc-4829-84a2-2b74653068e3)

Attempted: python36Packages.pyocr

Partial log (click to expand)
```
writing pyocr.egg-info/PKG-INFO
writing dependency_links to pyocr.egg-info/dependency_links.txt
writing requirements to pyocr.egg-info/requires.txt
writing top-level names to pyocr.egg-info/top_level.txt
reading manifest file 'pyocr.egg-info/SOURCES.txt'
writing manifest file 'pyocr.egg-info/SOURCES.txt'
running build_ext
error: /nix/store/cnsdnv92jxvjmc8cm7icn155jj81djca-tesseract-3.05.00-bin/lib/libtesseract.so: cannot open shared object file: No such file or directory
builder for '/nix/store/drhj2g7im50frf2w11wz1i63qa2xji1p-python3.6-pyocr-0.4.7.drv' failed with exit code 1
error: build of '/nix/store/drhj2g7im50frf2w11wz1i63qa2xji1p-python3.6-pyocr-0.4.7.drv' failed
```
