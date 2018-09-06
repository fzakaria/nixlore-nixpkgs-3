From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papirus-icon-theme: 20180401 -> 20180816
Date: Thu, 06 Sep 2018 23:28:11 +0000
Message-ID: <46230.c419273515@nixpkgs.nixlore.dev>
In-Reply-To: <46230@nixpkgs.nixlore.dev>
References: <46230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46230#issuecomment-419273515
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46230&attempt_id=de61f68f-b59e-44e9-ac57-6684d7761352)

Attempted: papirus-icon-theme

Partial log (click to expand)
```
trying https://github.com/PapirusDevelopmentTeam/papirus-icon-theme/archive/20180816.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   151    0   151    0     0    274      0 --:--:-- --:--:-- --:--:--   274
100 16.0M  100 16.0M    0     0  6512k      0  0:00:02  0:00:02 --:--:-- 12.7M
unpacking source archive /private/tmp/nix-build-source.drv-0/20180816.tar.gz
fixed-output derivation produced path '/nix/store/ghaqy4g968rkgws72xwwsa8aj13rcnkg-source' with sha256 hash '05kxgny9p6sdh2i0f36s6v6cawfmk7i8qjxych4z0sin7ancr4bm' instead of the expected hash '0rmf5hvp6711pyqdq5sdxkrjr21nbk6113r4a7d8735ynvm8znkk'
copying path '/nix/store/iqhfysn7yldnpii012ni8fs788pz8fcb-gtk+3-3.22.30-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/adc1xi8dll917gj0y3hz5rimq4skfp04-papirus-icon-theme-20180816.drv': 1 dependencies couldn't be built
error: build of '/nix/store/adc1xi8dll917gj0y3hz5rimq4skfp04-papirus-icon-theme-20180816.drv' failed
```
