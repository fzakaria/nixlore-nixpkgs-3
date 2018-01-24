From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20171022 -> 20180122
Date: Wed, 24 Jan 2018 00:47:19 +0000
Message-ID: <34121.r91034313@nixpkgs.nixlore.dev>
In-Reply-To: <34121@nixpkgs.nixlore.dev>
References: <34121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34121#pullrequestreview-91034313
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
copying path '/nix/store/bxpja3j21924glsxk35wabgk3d9w4br6-hook' from 'https://cache.nixos.org'...

trying http://ftpmirror.gnu.org/parallel/parallel-20180122.tar.bz2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 1677k  100 1677k    0     0  1677k      0  0:00:01  0:00:01 --:--:-- 5293k
output path '/nix/store/q7nqmxqv83ymjg8iy8b1vm36gbp0nyj6-parallel-20180122.tar.bz2' has sha256 hash '1wkbppb4mc56grl6jsp803sf0hm7mg5ff7qmxalp7sd0vxqw41p9' when '1wkkqghdjp9j2aqnrfh57kad1w41gdg7knhhlciczkm853f4d0sw' was expected
cannot build derivation '/nix/store/1ginkcn2inhj1fg9d1ij6k1s1srd5k4f-parallel-20180122.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1ginkcn2inhj1fg9d1ij6k1s1srd5k4f-parallel-20180122.drv' failed
```
