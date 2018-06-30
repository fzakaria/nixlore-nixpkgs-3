From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase: 2.0.0 -> 2.1.0
Date: Sat, 30 Jun 2018 19:06:29 +0000
Message-ID: <42731.c401560304@nixpkgs.nixlore.dev>
In-Reply-To: <42731@nixpkgs.nixlore.dev>
References: <42731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42731#issuecomment-401560304
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42731&attempt_id=dd01fa72-ae27-43b0-9c66-37f712e198fc)

Attempted: keybase

Partial log (click to expand)
```

trying https://github.com/keybase/client/archive/v2.1.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   122    0   122    0     0    234      0 --:--:-- --:--:-- --:--:--   234
100 32.8M  100 32.8M    0     0  7831k      0  0:00:04  0:00:04 --:--:-- 9504k
unpacking source archive /private/tmp/nix-build-source.drv-0/v2.1.0.tar.gz
fixed-output derivation produced path '/nix/store/djapnv3msibybqamnjf87ygbqlnp6q8q-source' with sha256 hash '16izsx5944byc930i6pqsbyrp316yyy8z5xvmzj0g8rgawajdx5h' instead of the expected hash '09z4vbni2d2vz8hzgw9r8ywcl2lbzzspjzs8k9qk6j4iki865vq8'
cannot build derivation '/nix/store/ga0drxcky4h6d1y9lk27isc0cdzs7si3-keybase-2.1.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/ga0drxcky4h6d1y9lk27isc0cdzs7si3-keybase-2.1.0.drv' failed
```
