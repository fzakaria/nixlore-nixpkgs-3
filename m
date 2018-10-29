From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python36Packages.dlib: 19.13 -> 19.16
Date: Mon, 29 Oct 2018 17:35:31 +0000
Message-ID: <49070.c434005534@nixpkgs.nixlore.dev>
In-Reply-To: <49070@nixpkgs.nixlore.dev>
References: <49070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49070#issuecomment-434005534
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49070&attempt_id=5005df25-3801-4bfe-b178-7017a4737347)

Attempted: python36Packages.dlib

Partial log (click to expand)
```
tools/python/test/test_point.py ...                                      [ 43%]
tools/python/test/test_range.py .....                                    [ 50%]
tools/python/test/test_rgb_pixel.py .                                    [ 52%]
tools/python/test/test_sparse_vector.py ....                             [ 57%]
tools/python/test/test_svm_c_trainer.py ............                     [ 74%]
tools/python/test/test_vector.py ..................                      [100%]

===================== 66 passed, 5 skipped in 1.99 seconds =====================
pytestcachePhase
/nix/store/0vkm30ys10rvjsn4ax3ar2x176pbi094-python3.6-dlib-19.16
```
