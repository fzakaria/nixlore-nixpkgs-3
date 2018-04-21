From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peercoin: init 0.6.2
Date: Sat, 21 Apr 2018 20:57:38 +0000
Message-ID: <26508.c383329703@nixpkgs.nixlore.dev>
In-Reply-To: <26508@nixpkgs.nixlore.dev>
References: <26508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26508#issuecomment-383329703
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.26508&attempt_id=18da038b-dccc-4cbe-96ae-e80d4cd25eeb)

Attempted: altcoins.peercoin, altcoins.peercoind

Partial log (click to expand)
```
trying https://github.com/peercoin/peercoin/archive/v0.5.4ppc.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   128    0   128    0     0    262      0 --:--:-- --:--:-- --:--:--   262
100 1672k    0 1672k    0     0   829k      0 --:--:--  0:00:02 --:--:-- 1534k
unpacking source archive /build/v0.5.4ppc.tar.gz
fixed-output derivation produced path '/nix/store/l0hw4mxy1g4xxv84z26ql8q216m3jym5-source' with sha256 hash '0sj2q68vf3sfhhxc6w7sjyc6lj9fy72llb5blbnw52sw34xvly6w' instead of the expected hash '17k4lxa2gdy5ir5q3l0d5y7wm8fhlyww7hakiqfvj05zgc49sxjj'
cannot build derivation '/nix/store/5354qwjq6qgc59n8r8qvlfgk6z9rxpxv-peercoin-0.5.4ppc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gxhw6r4r1wswrnhwcknah1p700cr12l9-peercoind-0.5.4ppc.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/5354qwjq6qgc59n8r8qvlfgk6z9rxpxv-peercoin-0.5.4ppc.drv', '/nix/store/gxhw6r4r1wswrnhwcknah1p700cr12l9-peercoind-0.5.4ppc.drv' failed
```
