From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: 0.4.2 -> 0.4.3
Date: Thu, 07 Jun 2018 16:22:24 +0000
Message-ID: <41636.c395481384@nixpkgs.nixlore.dev>
In-Reply-To: <41636@nixpkgs.nixlore.dev>
References: <41636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41636#issuecomment-395481384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41636&attempt_id=da4b525b-7a05-4eeb-b97d-631144b1194f)

Attempted: nheko

Partial log (click to expand)
```
building '/nix/store/2g6707fb036lxzy5hs9ldy1b009mbby9-source.drv'...

trying https://github.com/mujx/nheko/archive/v0.4.3.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   118    0   118    0     0    307      0 --:--:-- --:--:-- --:--:--   307
100 4356k    0 4356k    0     0  2501k      0 --:--:--  0:00:01 --:--:-- 3536k
unpacking source archive /build/v0.4.3.tar.gz
cannot build derivation '/nix/store/jvl69sv8yscxhkbhsxavgmp5ngqf9i9x-nheko-0.4.3.drv': 3 dependencies couldn't be built
error: build of '/nix/store/jvl69sv8yscxhkbhsxavgmp5ngqf9i9x-nheko-0.4.3.drv' failed
```
