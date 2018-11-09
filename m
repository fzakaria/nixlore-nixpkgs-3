From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.shippai: 0.2.4 -> 0.3.0
Date: Fri, 09 Nov 2018 05:29:53 +0000
Message-ID: <49964.c437254740@nixpkgs.nixlore.dev>
In-Reply-To: <49964@nixpkgs.nixlore.dev>
References: <49964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49964#issuecomment-437254740
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49964&attempt_id=c1021668-4af7-483e-85cb-62d6f4d7d14f)

Attempted: vdirsyncer

Partial log (click to expand)
```
    'shippai_cast_error_{}'.format(name)
E   AttributeError: cffi library '/nix/store/g5fpg3d0mgsym5c0pdvb1rykmq67n5gw-vdirsyncer-0.17.0a3/lib/python3.6/site-packages/vdirsyncer/_native__lib.so' has no function, constant or global variable named 'shippai_cast_error_DavError'
=========================== slowest 3 test durations ===========================
0.24s call     tests/storage/test_singlefile.py::TestSingleFileStorage::test_generic[VCARD]
0.19s call     tests/storage/test_singlefile.py::TestSingleFileStorage::test_generic[VTODO]
0.18s call     tests/storage/test_singlefile.py::TestSingleFileStorage::test_generic[VEVENT]
============== 30 failed, 163 passed, 102 skipped in 4.41 seconds ==============
make: *** [Makefile:78: storage-test] Error 1
builder for '/nix/store/dzsfl0c5mai9lzghrya35rf8si1dz085-vdirsyncer-0.17.0a3.drv' failed with exit code 2
error: build of '/nix/store/dzsfl0c5mai9lzghrya35rf8si1dz085-vdirsyncer-0.17.0a3.drv' failed
```
