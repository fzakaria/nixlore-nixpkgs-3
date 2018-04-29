From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.isort: 4.2.5 -> 4.3.4
Date: Sun, 29 Apr 2018 18:39:19 +0000
Message-ID: <36426.c385271899@nixpkgs.nixlore.dev>
In-Reply-To: <36426@nixpkgs.nixlore.dev>
References: <36426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36426#issuecomment-385271899
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36426&attempt_id=6f00d92f-6727-4fcf-bc5e-06802de02450)

Attempted: python2.pkgs.isort, python3.pkgs.isort

Partial log (click to expand)
```
test_isort.py .......................................................... [ 50%]
..........................................................               [100%]

=================== 116 passed, 3 deselected in 6.13 seconds ===================
test_isort.py .......................................................... [ 50%]
..........................................................               [100%]

================== 116 passed, 3 deselected in 30.71 seconds ===================
/nix/store/jafiyzmjiv43qcaiy5v7scpgyr7jx475-python2.7-isort-4.3.4
/nix/store/izrsh0adnyspy8mg1fz15slypsjrv3sp-python3.6-isort-4.3.4
```
