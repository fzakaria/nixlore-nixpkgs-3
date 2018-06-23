From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-du: 0.1.2 -> 0.2.0
Date: Sat, 23 Jun 2018 12:59:53 +0000
Message-ID: <42395.c399676621@nixpkgs.nixlore.dev>
In-Reply-To: <42395@nixpkgs.nixlore.dev>
References: <42395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42395#issuecomment-399676621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42395&attempt_id=35175c3d-72f8-44ec-b054-c3aefff632df)

Attempted: nix-du

Partial log (click to expand)
```

trying https://github.com/symphorien/nix-du/archive/v0.2.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   125    0   125    0     0    335      0 --:--:-- --:--:-- --:--:--   334
100 46568    0 46568    0     0  51456      0 --:--:-- --:--:-- --:--:-- 51456
unpacking source archive /build/v0.2.0.tar.gz
cannot build derivation '/nix/store/rzj2rgfb8dky92b6in3hcm9hqzm2231c-nix-du-0.2.0-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/p2cn0gi90znr3dgjg7wqh39613lxc5sb-nix-du-0.2.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/p2cn0gi90znr3dgjg7wqh39613lxc5sb-nix-du-0.2.0.drv' failed
```
