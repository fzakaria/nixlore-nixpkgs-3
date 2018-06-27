From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skribilo: New Package(s)
Date: Wed, 27 Jun 2018 03:06:15 +0000
Message-ID: <42122.c400528518@nixpkgs.nixlore.dev>
In-Reply-To: <42122@nixpkgs.nixlore.dev>
References: <42122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42122#issuecomment-400528518
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42122&attempt_id=1f0956e4-cb45-4419-a9e3-f0c39a8b3e2e)

Attempted: guile-reader, skribilo

Partial log (click to expand)
```

trying https://aur.archlinux.org/cgit/aur.git/tree/register.patch?h=guile-reader-git&id=52beb87d4f6ff4c59e6b301ac1fbd574e0d9eaf2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  6079    0  6079    0     0  33585      0 --:--:-- --:--:-- --:--:-- 33401
fixed-output derivation produced path '/nix/store/v9982hbscqj2pj1m0prank3wkfldpfaf-0001-fix-prototypes.patch' with sha256 hash '0mdqa9w1p6cmli6976v4wi0sw9r4p5prkj7lzfd1877wk11c9c73' instead of the expected hash '0wmxjf0a2h0fg4znzfvnkagqd5wm2aa9fym6vykxwk2c88xl76w7'
cannot build derivation '/nix/store/g57q72y2fmc0m51r97z7nqwp9hdaqwhz-guile-reader-0.6.2.drv': 1 dependencies couldn't be built
copying path '/nix/store/4m2ff4yd1svn03fv519l2q7gljygalsv-imagemagick-6.9.9-34-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/gx82n9lsd508dcv2naamjnlwag81vk8j-skribilo-0.9.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/g57q72y2fmc0m51r97z7nqwp9hdaqwhz-guile-reader-0.6.2.drv', '/nix/store/gx82n9lsd508dcv2naamjnlwag81vk8j-skribilo-0.9.4.drv' failed
```
