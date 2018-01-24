From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20171022 -> 20180122
Date: Wed, 24 Jan 2018 00:47:25 +0000
Message-ID: <34121.r91034322@nixpkgs.nixlore.dev>
In-Reply-To: <34121@nixpkgs.nixlore.dev>
References: <34121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34121#pullrequestreview-91034322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```


trying http://ftpmirror.gnu.org/parallel/parallel-20180122.tar.bz2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0

  3 1677k    3 67803    0     0  67803      0  0:00:25  0:00:01  0:00:24 67803
 21 1677k   21  368k    0     0   184k      0  0:00:09  0:00:02  0:00:07  317k
 65 1677k   65 1092k    0     0   364k      0  0:00:04  0:00:03  0:00:01  523k
100 1677k  100 1677k    0     0   559k      0  0:00:03  0:00:03 --:--:--  665k
output path ‘/nix/store/q7nqmxqv83ymjg8iy8b1vm36gbp0nyj6-parallel-20180122.tar.bz2’ has sha256 hash ‘1wkbppb4mc56grl6jsp803sf0hm7mg5ff7qmxalp7sd0vxqw41p9’ when ‘1wkkqghdjp9j2aqnrfh57kad1w41gdg7knhhlciczkm853f4d0sw’ was expected
cannot build derivation ‘/nix/store/3jnagv03bn5jspv79wsv4yc19d75gx11-parallel-20180122.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/3jnagv03bn5jspv79wsv4yc19d75gx11-parallel-20180122.drv’ failed
```
