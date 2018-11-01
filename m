From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.zstd: init at 1.3.5.1
Date: Thu, 01 Nov 2018 02:06:23 +0000
Message-ID: <49339.c434906863@nixpkgs.nixlore.dev>
In-Reply-To: <49339@nixpkgs.nixlore.dev>
References: <49339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49339#issuecomment-434906863
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49339&attempt_id=4c8b0f4e-cc8f-4f59-b955-2a56fd322c77)

Attempted: python2Packages.zstd, python3Packages.zstd

Partial log (click to expand)
```
rootdir: /build/source, inifile:
collected 16 items

tests/test_compress.py ........s..ss                                     [ 81%]
tests/test_version.py s..                                                [100%]

===================== 12 passed, 4 skipped in 0.08 seconds =====================
pytestcachePhase
/nix/store/0n0q3qal28h8nx6vd5jxydqiphk88ax3-python2.7-zstd-1.3.5.1
/nix/store/1l02m8hpn43gigbj4jakszc6fcf9qvj4-python3.6-zstd-1.3.5.1
```
