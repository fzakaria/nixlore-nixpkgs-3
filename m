From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxPackages.tor-browser: 8.0.2 -> 8.0.3
Date: Fri, 26 Oct 2018 19:02:02 +0000
Message-ID: <49173.c433511655@nixpkgs.nixlore.dev>
In-Reply-To: <49173@nixpkgs.nixlore.dev>
References: <49173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49173#issuecomment-433511655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49173&attempt_id=390d9976-6f0a-44ce-97b9-e137fab7a9b9)

Attempted: firefoxPackages.tor-browser

Partial log (click to expand)
```
cannot build derivation '/nix/store/vqhk2zgl0hiy6s1k22mnb54xjlzbxf55-hook.drv': 1 dependencies couldn't be built

trying https://github.com/SLNOS/tor-browser/archive/bd512ad9c40069adfc983f4f03dbd9d220cdf2f9.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   159    0   159    0     0    404      0 --:--:-- --:--:-- --:--:--   403
100  367M    0  367M    0     0  7995k      0 --:--:--  0:00:47 --:--:-- 7203k
unpacking source archive /build/bd512ad9c40069adfc983f4f03dbd9d220cdf2f9.tar.gz
cannot build derivation '/nix/store/506bifjy2781qwvp2s7cfvm96g71lh0p-tor-browser-unwrapped-8.0.3.drv': 3 dependencies couldn't be built
error: build of '/nix/store/506bifjy2781qwvp2s7cfvm96g71lh0p-tor-browser-unwrapped-8.0.3.drv' failed
```
