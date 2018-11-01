From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.zstd: init at 1.3.5.1
Date: Thu, 01 Nov 2018 02:06:54 +0000
Message-ID: <49339.c434906943@nixpkgs.nixlore.dev>
In-Reply-To: <49339@nixpkgs.nixlore.dev>
References: <49339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49339#issuecomment-434906943
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49339&attempt_id=a8022139-7efc-4787-81fe-ecad39e06063)

Attempted: python2Packages.zstd, python3Packages.zstd

Partial log (click to expand)
```
rootdir: /build/source, inifile:
collected 16 items

tests/test_compress.py ........s..ss                                     [ 81%]
tests/test_version.py s..                                                [100%]

===================== 12 passed, 4 skipped in 0.07 seconds =====================
pytestcachePhase
/nix/store/8i3ry1bylrrp2ny82blq3dq2cjlxqvya-python2.7-zstd-1.3.5.1
/nix/store/dzxsqlvpji5n18g1g8vq8wmdj1q6gylh-python3.6-zstd-1.3.5.1
```
