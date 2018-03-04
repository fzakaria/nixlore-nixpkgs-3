From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init bulletml and rrootage
Date: Sun, 04 Mar 2018 20:34:46 +0000
Message-ID: <35482.c370261625@nixpkgs.nixlore.dev>
In-Reply-To: <35482@nixpkgs.nixlore.dev>
References: <35482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35482#issuecomment-370261625
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35482&attempt_id=56352049-0086-423c-9691-7a2b4e120b53)

Partial log (click to expand)
```

  0 3819k    0 16384    0     0  20505      0  0:03:10 --:--:--  0:03:10 20505
100 3819k  100 3819k    0     0  2845k      0  0:00:01  0:00:01 --:--:-- 7004k
building path(s) ‘/nix/store/smavjxhx7mx35w1gc2cmh1r8a1kqigp6-warnings.patch’

trying https://sources.debian.org/data/main/b/bulletml/0.0.6-7/debian/patches/warnings.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  1511  100  1511    0     0  14254      0 --:--:-- --:--:-- --:--:-- 14121
cannot build derivation ‘/nix/store/99qv03iqvvn92i2a3vsvx0gfnl48dk4i-bulletml-0.0.6.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/4fhpslkxh0jp1m10srpikq75p31cscvs-rrootage-0.23a.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/4fhpslkxh0jp1m10srpikq75p31cscvs-rrootage-0.23a.drv’, ‘/nix/store/99qv03iqvvn92i2a3vsvx0gfnl48dk4i-bulletml-0.0.6.drv’ failed
```
