From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python36Packages.dlib: 19.13 -> 19.16
Date: Wed, 24 Oct 2018 18:58:59 +0000
Message-ID: <49070.c432786361@nixpkgs.nixlore.dev>
In-Reply-To: <49070@nixpkgs.nixlore.dev>
References: <49070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49070#issuecomment-432786361
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49070&attempt_id=80ea3166-7dc1-4027-8a8f-3b02438de586)

Attempted: python36Packages.dlib

Partial log (click to expand)
```
tools/python/test/test_point.py ...                                      [ 43%]
tools/python/test/test_range.py .....                                    [ 50%]
tools/python/test/test_rgb_pixel.py .                                    [ 52%]
tools/python/test/test_sparse_vector.py ....                             [ 57%]
tools/python/test/test_svm_c_trainer.py ............                     [ 74%]
tools/python/test/test_vector.py ..................                      [100%]

===================== 66 passed, 5 skipped in 1.76 seconds =====================
pytestcachePhase
/nix/store/pj4pba1xn728bq2imyncl9jdsxfn985x-python3.6-dlib-19.16
```
