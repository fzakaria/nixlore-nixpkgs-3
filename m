From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.pelican: 3.7.1 -> 4.0.0
Date: Mon, 19 Nov 2018 04:42:36 +0000
Message-ID: <50669.c439770049@nixpkgs.nixlore.dev>
In-Reply-To: <50669@nixpkgs.nixlore.dev>
References: <50669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50669#issuecomment-439770049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50669&attempt_id=8c7b12c2-f454-4176-8eb0-6025c617a32e)

Attempted: python36Packages.pelican

Partial log (click to expand)
```

trying https://github.com/getpelican/pelican/archive/4.0.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   125    0   125    0     0    698      0 --:--:-- --:--:-- --:--:--   702
100 1283k    0 1283k    0     0  2108k      0 --:--:-- --:--:-- --:--:-- 12.1M
unpacking source archive /private/tmp/nix-build-source.drv-0/4.0.0.tar.gz
fixed-output derivation produced path '/nix/store/761s32p9x07g7km0ckc2a083r9xhxpvb-source' with sha256 hash '06km49gknhnhf2jq236q6h8chaff5yh825kpcd4li1hvcg76w3pz' instead of the expected hash '1lm18m8r5pba6r7lvl76q5vcmrvh18ih5iddvpk8jiwmmicn3j91'
cannot build derivation '/nix/store/yy4x2pqmgxghpr4rs3fsi50l8zr9qna1-python3.6-pelican-4.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/yy4x2pqmgxghpr4rs3fsi50l8zr9qna1-python3.6-pelican-4.0.0.drv' failed
```
