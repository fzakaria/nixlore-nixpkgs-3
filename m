From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.construct: Fix darwin build
Date: Sun, 11 Mar 2018 07:40:50 +0000
Message-ID: <36774.c372095908@nixpkgs.nixlore.dev>
In-Reply-To: <36774@nixpkgs.nixlore.dev>
References: <36774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36774#issuecomment-372095908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36774&attempt_id=2c442dac-c11a-4001-9b1a-62acbaada2ab)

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
======= 200 passed, 1 deselected, 13 xfailed, 3 xpassed in 40.91 seconds =======
/nix/store/jdp6jx6id1pks8vm6p4wlcg5ycl63fjl-python2.7-construct-2.8.16
```
