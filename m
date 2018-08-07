From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: g3.4.1 -> g3.5.0
Date: Tue, 07 Aug 2018 06:16:34 +0000
Message-ID: <44590.c410945682@nixpkgs.nixlore.dev>
In-Reply-To: <44590@nixpkgs.nixlore.dev>
References: <44590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44590#issuecomment-410945682
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44590&attempt_id=e613fac0-5f96-4607-b1f5-3134937a5006)

Attempted: gzdoom

Partial log (click to expand)
```
building '/nix/store/67dpnhvr8wz6v45sg8k37a50la2kcmmw-source.drv'...

trying https://github.com/coelckers/gzdoom/archive/g3.5.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   124    0   124    0     0    300      0 --:--:-- --:--:-- --:--:--   300
100 9742k    0 9742k    0     0  4792k      0 --:--:--  0:00:02 --:--:-- 9861k
unpacking source archive /build/g3.5.0.tar.gz
cannot build derivation '/nix/store/kv3gsspximscv5dbkm56srxkjprbjdpg-gzdoom-3.5.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/kv3gsspximscv5dbkm56srxkjprbjdpg-gzdoom-3.5.0.drv' failed
```
