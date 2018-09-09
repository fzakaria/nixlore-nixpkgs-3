From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tifffile: fix python 2 build
Date: Sun, 09 Sep 2018 10:12:53 +0000
Message-ID: <46415.c419704640@nixpkgs.nixlore.dev>
In-Reply-To: <46415@nixpkgs.nixlore.dev>
References: <46415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46415#issuecomment-419704640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46415&attempt_id=f3b7e272-274a-4b30-9bf1-4dc855e205ed)

Attempted: python27Packages.tifffile

Partial log (click to expand)
```
test_tifffile.TestSave.test_imsave_roundtrip(<type 'numpy.int16'>, array([[[28369, 12716, 26060, 21372], ... ok
test_tifffile.TestSave.test_imsave_roundtrip(<type 'numpy.float64'>, array([[[2.57466478e-01, 9.58594447e-01, 8.18057397e-01, 7.24228606e-01], ... ok
test_tifffile.test_imread_uint16 ... SKIP: Skipping test: test_imread_uint16: Test skipped due to test condition
test_tifffile.test_imread_uint16_big_endian ... SKIP: Skipping test: test_imread_uint16_big_endian: Test skipped due to test condition

----------------------------------------------------------------------
Ran 17 tests in 0.199s

OK (SKIP=2)
/nix/store/zx98shvfn89gmjjskpw48phjmsmswbg6-python2.7-tifffile-0.15.1
```
