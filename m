From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink: 0.13.0 -> 0.14.2
Date: Tue, 26 Jun 2018 20:16:20 +0000
Message-ID: <42625.c400447180@nixpkgs.nixlore.dev>
In-Reply-To: <42625@nixpkgs.nixlore.dev>
References: <42625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42625#issuecomment-400447180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42625&attempt_id=ba2fa477-3377-459e-bceb-d5c233ae2b2b)

Attempted: streamlink

Partial log (click to expand)
```

trying https://github.com/streamlink/streamlink/archive/0.14.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   129    0   129    0     0   1240      0 --:--:-- --:--:-- --:--:--  1252
100 29.3M  100 29.3M    0     0  36.1M      0 --:--:-- --:--:-- --:--:-- 51.4M
unpacking source archive /build/0.14.0.tar.gz
fixed-output derivation produced path '/nix/store/rglfjf81wqpamsjxs6i334fkir77g64f-source' with sha256 hash '1nwcb4xvk2parx1pd5l79j5ykm8s5g54p8klihn2m813mx4ivfrc' instead of the expected hash '0bmw2jsmi6gdg22fgakbzjl93mn3dl5kc6gjdrvpk4cziyk2apdg'
cannot build derivation '/nix/store/ngyk2g50m1if357c70lhp86ckshbq2vw-streamlink-0.14.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ngyk2g50m1if357c70lhp86ckshbq2vw-streamlink-0.14.0.drv' failed
```
