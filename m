From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.construct: Fix darwin build
Date: Sun, 11 Mar 2018 13:36:06 +0000
Message-ID: <36774.c372116089@nixpkgs.nixlore.dev>
In-Reply-To: <36774@nixpkgs.nixlore.dev>
References: <36774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36774#issuecomment-372116089
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36774&attempt_id=375270bc-8f6b-4561-aad5-765dcf3b1678)

Attempted: pythonPackages.construct

Partial log (click to expand)
```
tests/examples/test_protocols.py ....x........                           [ 78%]
tests/lib/test_binary.py .......                                         [ 81%]
tests/lib/test_bitstream.py ..                                           [ 82%]
tests/lib/test_container.py .....x.........................              [ 96%]
tests/lib/test_hex.py .                                                  [ 97%]
tests/lib/test_py3compat.py ......                                       [100%]

============================== 1 tests deselected ==============================
======= 200 passed, 1 deselected, 13 xfailed, 3 xpassed in 5.78 seconds ========
/nix/store/g3nmzkrr2wp9xiz9qr22zadj7xg2k7c4-python2.7-construct-2.8.16
```
