From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-icon-theme: init at 15.12.52
Date: Wed, 28 Feb 2018 20:37:46 +0000
Message-ID: <36142.c369374535@nixpkgs.nixlore.dev>
In-Reply-To: <36142@nixpkgs.nixlore.dev>
References: <36142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36142#issuecomment-369374535
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36142&attempt_id=2d780e09-706a-4f0a-92ee-580f93bffd98)

Partial log (click to expand)
```
trying https://github.com/linuxdeepin/deepin-icon-theme/archive/15.12.52.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   139    0   139    0     0    594      0 --:--:-- --:--:-- --:--:--   594
copying path '/nix/store/x7ghihl0fj37dda4yj51xh47q8fciwlj-gtk+3-3.22.26-dev' from 'https://cache.nixos.org'...
100 10.4M  100 10.4M    0     0  7827k      0  0:00:01  0:00:01 --:--:-- 11.0M
unpacking source archive /private/tmp/nix-build-source.drv-0/15.12.52.tar.gz
output path '/nix/store/8pxlvx23h069pwzjlbnzpjdcylml16rd-source' has r:sha256 hash '141in9jlflmckd8rg4605dfks84p1p6b1zdbhbiwrg11xbl66f3l' when '0fgmii3qzdl9n9vh7zq54n75d200w6xw7gbgzdaxjxm3b10bjl38' was expected
cannot build derivation '/nix/store/8w1bzn41bysmnybc8sf4wqbhqwpc6qff-deepin-icon-theme-15.12.52.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8w1bzn41bysmnybc8sf4wqbhqwpc6qff-deepin-icon-theme-15.12.52.drv' failed
```
