From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.shippai: 0.2.4 -> 0.3.0
Date: Fri, 09 Nov 2018 05:37:25 +0000
Message-ID: <49964.c437255840@nixpkgs.nixlore.dev>
In-Reply-To: <49964@nixpkgs.nixlore.dev>
References: <49964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49964#issuecomment-437255840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49964&attempt_id=8c7941a6-f32e-4cad-9c20-24f585ad195f)

Attempted: vdirsyncer

Partial log (click to expand)
```
    'shippai_cast_error_{}'.format(name)
E   AttributeError: cffi library '/nix/store/28n2l6ibwnyqrkcz94kwvyg3cnjpm67z-vdirsyncer-0.17.0a3/lib/python3.6/site-packages/vdirsyncer/_native__lib.so' has no function, constant or global variable named 'shippai_cast_error_DavError'
=========================== slowest 3 test durations ===========================
0.09s call     tests/storage/test_singlefile.py::TestSingleFileStorage::test_generic[VCARD]
0.07s call     tests/storage/test_singlefile.py::TestSingleFileStorage::test_generic[VTODO]
0.06s call     tests/storage/test_singlefile.py::TestSingleFileStorage::test_generic[VEVENT]
============== 30 failed, 163 passed, 102 skipped in 4.19 seconds ==============
make: *** [Makefile:78: storage-test] Error 1
builder for '/nix/store/qvsmvhbyn2djsgcfjnjxlp00if60lgpa-vdirsyncer-0.17.0a3.drv' failed with exit code 2
error: build of '/nix/store/qvsmvhbyn2djsgcfjnjxlp00if60lgpa-vdirsyncer-0.17.0a3.drv' failed
```
