From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpPackages.phpc(s|bf): 3.3.0 -> 3.3.1
Date: Fri, 27 Jul 2018 06:11:43 +0000
Message-ID: <44143.c408321763@nixpkgs.nixlore.dev>
In-Reply-To: <44143@nixpkgs.nixlore.dev>
References: <44143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44143#issuecomment-408321763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44143&attempt_id=5e96f3f1-762c-41c1-836a-cdf0ada0aea5)

Attempted: phpPackages.phpcbf, phpPackages.phpcs

Partial log (click to expand)
```
100   600    0   600    0     0   5263      0 --:--:-- --:--:-- --:--:--  5263
100   599    0   599    0     0   5254      0 --:--:-- --:--:-- --:--:--  5300
100 1111k  100 1111k    0     0  3846k      0 --:--:-- --:--:-- --:--:-- 3846k
100 1111k  100 1111k    0     0  3269k      0 --:--:-- --:--:-- --:--:-- 3269k
building '/nix/store/swp92xyf05pb9957qs021lxkgiac6k5b-phpcbf-3.3.1.drv'...
building '/nix/store/x13z2zmqx9klv37z88s333gmzbzrbl4z-phpcs-3.3.1.drv'...
installing
installing
/nix/store/xs8g5z76hn73ghdd5k2vw3j3l5x7rrg5-phpcbf-3.3.1
/nix/store/ln1qml04a2xcqkx2gb5f8x7cmhybznz5-phpcs-3.3.1
```
