From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PySolFC: 2.0 -> 2.6.4
Date: Sun, 19 Aug 2018 22:15:01 +0000
Message-ID: <45347.c414159747@nixpkgs.nixlore.dev>
In-Reply-To: <45347@nixpkgs.nixlore.dev>
References: <45347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45347#issuecomment-414159747
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45347&attempt_id=c41a0b56-9714-4885-ab8c-d7423c55f9fb)

Attempted: pysolfc

Partial log (click to expand)
```
100   280  100   280    0     0    942      0 --:--:-- --:--:-- --:--:--   939
100   274  100   274    0     0    300      0 --:--:-- --:--:-- --:--:--   300
100   276  100   276    0     0    258      0  0:00:01  0:00:01 --:--:--     0
100   272  100   272    0     0    222      0  0:00:01  0:00:01 --:--:--   222
100   274  100   274    0     0    198      0  0:00:01  0:00:01 --:--:--   198
100  125k  100  125k    0     0  65215      0  0:00:01  0:00:01 --:--:-- 65215
fixed-output derivation produced path '/nix/store/d248z5jzi73906r0nnv2cfacq069bpv5-PySolFC-Cardsets-2.0.tar.bz2' with sha256 hash '05w9cwd0i2r7bfzng006wiknbydk6k0nwgjvxdgb22lwczskplda' instead of the expected hash '19vwykrj72bygli8a6krdv9kwkhc4rj5lknqcgjbgcwi04vdd263'
copying path '/nix/store/gk7b105bphmd8a984i2p17iy135zqqzv-python2.7-pygame-1.9.4' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/ams4y5y5kk5k8vwks2vkq3z6icg96wyy-PySolFC-2.4.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/ams4y5y5kk5k8vwks2vkq3z6icg96wyy-PySolFC-2.4.0.drv' failed
```
