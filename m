From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-integration: Fix font style name bug with Qt >= 5.8
Date: Sat, 03 Feb 2018 17:57:30 +0000
Message-ID: <34526.c362839997@nixpkgs.nixlore.dev>
In-Reply-To: <34526@nixpkgs.nixlore.dev>
References: <34526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34526#issuecomment-362839997
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34526&attempt_id=c2977626-9bb2-48c8-a3ce-140b0cc45c22)

Partial log (click to expand)
```
fetching path ‘/nix/store/mikskfygfv5lw9fjiq6dxjdvh9apqn55-breeze-qt5-5.11.5-dev’...
could not download ‘http://192.168.0.203:32062/mikskfygfv5lw9fjiq6dxjdvh9apqn55.narinfo’ (Curl error 7)

*** Downloading ‘http://cache.nixos.org/nar/1hvl41rc38q20p13vkr2zfvfgqashmvpi7zcdqj3v3451lpbz537.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/mikskfygfv5lw9fjiq6dxjdvh9apqn55-breeze-qt5-5.11.5-dev’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  3400  100  3400    0     0   3400      0  0:00:01 --:--:--  0:00:01 11147

cannot build derivation ‘/nix/store/qqnjq068wibckf345smc7q26vmj1r3cx-plasma-integration-5.11.5.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/qqnjq068wibckf345smc7q26vmj1r3cx-plasma-integration-5.11.5.drv’ failed
```
