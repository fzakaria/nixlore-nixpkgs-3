From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.face_recognition: 1.2.1 -> 1.2.2
Date: Tue, 03 Apr 2018 10:15:06 +0000
Message-ID: <38361.c378200433@nixpkgs.nixlore.dev>
In-Reply-To: <38361@nixpkgs.nixlore.dev>
References: <38361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38361#issuecomment-378200433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38361&attempt_id=7f510a7c-2510-4639-b7b4-f8792f9e95fa)

Attempted: python2.pkgs.dlib, python3.pkgs.dlib

Partial log (click to expand)
```
tools/python/test/test_matrix.py ......                                  [ 39%]
tools/python/test/test_point.py ...                                      [ 45%]
tools/python/test/test_range.py .....                                    [ 54%]
tools/python/test/test_rgb_pixel.py .                                    [ 56%]
tools/python/test/test_sparse_vector.py ....                             [ 64%]
tools/python/test/test_vector.py ..................                      [100%]

========================== 51 passed in 3.23 seconds ===========================
/nix/store/7dp4adw4r2ah9mpy5bb71bcxyznj1z3k-python2.7-dlib-19.9
/nix/store/saxjq6rnc6wspnqwvpyr1djcpx6crcp1-python3.6-dlib-19.9
```
