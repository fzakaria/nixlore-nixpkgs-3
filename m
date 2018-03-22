From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xxdiff-tip: 4.0.1.20170623 -> 401
Date: Thu, 22 Mar 2018 02:32:52 +0000
Message-ID: <37605.c375159172@nixpkgs.nixlore.dev>
In-Reply-To: <37605@nixpkgs.nixlore.dev>
References: <37605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37605#issuecomment-375159172
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37605&attempt_id=e6e37223-9bed-4e50-aeb2-eb2087a8915b)

Attempted: xxdiff-tip

Partial log (click to expand)
```
building '/nix/store/dj1ilff5mj1symx4rshj548qqqah4nni-source.drv'...

trying https://bitbucket.org/blais/xxdiff/get/5e5f885dfc43559549a81c59e9e8c9525306356a.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 1996k  100 1996k    0     0  9373k      0 --:--:-- --:--:-- --:--:-- 9329k
unpacking source archive /build/5e5f885dfc43559549a81c59e9e8c9525306356a.tar.gz
fixed-output derivation produced path '/nix/store/cfbk70h07069hp50hw5agc93k64hw64z-source' with sha256 hash '0gbvxrkwkbvag3298j89smszghpr8ilxxfb0cvsknfqdf15b296w' instead of the expected hash '0x954xinn91clf0v7bg4p5nx72lzy2jf6hzhx31zi2ff2v01p4qx'
cannot build derivation '/nix/store/xp8sj7in8r06qjh1p2isgzpgdwpkyg8j-xxdiff-401.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/xp8sj7in8r06qjh1p2isgzpgdwpkyg8j-xxdiff-401.drv' failed
```
