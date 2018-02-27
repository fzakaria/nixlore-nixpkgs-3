From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkdocs: 0.16.3 -> 0.17.2
Date: Tue, 27 Feb 2018 14:55:46 +0000
Message-ID: <35860.c368904789@nixpkgs.nixlore.dev>
In-Reply-To: <35860@nixpkgs.nixlore.dev>
References: <35860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35860#issuecomment-368904789
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35860&attempt_id=58d4b2c3-a73c-4e88-aa0d-f28c1d8481ad)

Partial log (click to expand)
```
copying path '/nix/store/3yaxs0da3caq3dgx88b4yfys2b73ydcz-python2.7-nose-exclude-0.5.0' from 'https://cache.nixos.org'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   121    0   121    0     0    207      0 --:--:-- --:--:-- --:--:--   207
copying path '/nix/store/s26sbqv5ww83166k2m5h20x3389x21d6-python2.7-livereload-2.5.1' from 'https://cache.nixos.org'...
100 1787k    0 1787k    0     0   627k      0 --:--:--  0:00:02 --:--:-- 1203k
unpacking source archive /private/tmp/nix-build-source.drv-0/0.17.2.tar.gz
output path '/nix/store/qanavfc8py4c4lcifkqicw7yhh920s8y-source' has r:sha256 hash '1gn7v3yn2kzcjmbh089x0lc7gr3vzv619hp2f28riwcsl30q38i5' when '0hpjs9qj0nr57a249yv8xvl61d3d2rrdfqxp1fm28z77l2xjj772' was expected
cannot build derivation '/nix/store/bv7ydl2di7ia8ih1hk0bg1x8cjg68x1b-mkdocs-0.17.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bv7ydl2di7ia8ih1hk0bg1x8cjg68x1b-mkdocs-0.17.2.drv' failed
```
