From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.isort: 4.2.5 -> 4.3.4
Date: Sun, 29 Apr 2018 18:38:42 +0000
Message-ID: <36426.c385271864@nixpkgs.nixlore.dev>
In-Reply-To: <36426@nixpkgs.nixlore.dev>
References: <36426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36426#issuecomment-385271864
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36426&attempt_id=5dd2f0da-459d-4ef1-a84e-c57073238509)

Attempted: python2.pkgs.isort, python3.pkgs.isort

Partial log (click to expand)
```
test_isort.py .......................................................... [ 50%]
..........................................................               [100%]

=================== 116 passed, 3 deselected in 3.52 seconds ===================
test_isort.py .......................................................... [ 50%]
..........................................................               [100%]

================== 116 passed, 3 deselected in 14.75 seconds ===================
/nix/store/fybh12lswybcgzw6s3qn2xy3kvy8kqz8-python2.7-isort-4.3.4
/nix/store/mxhcazyhh8mnqc22aps0b1zi8a2w6npw-python3.6-isort-4.3.4
```
