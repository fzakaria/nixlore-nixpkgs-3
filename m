From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bro: 2.4.1 -> 2.5
Date: Fri, 18 Nov 2016 12:21:49 +0000
Message-ID: <20520.c261519616@nixpkgs.nixlore.dev>
In-Reply-To: <20520@nixpkgs.nixlore.dev>
References: <20520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20520#issuecomment-261519616
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Building in /run/user/0/nox-review-z_rbrnvt: bro
these derivations will be built:
  /nix/store/1bqn5rl2nz1bhh5mikqwlnjqzhx1d3n1-bro-2.5.tar.gz.drv
  /nix/store/yqxv68xwsdzr6w3d47jgafbs88vf1sys-bro-2.5.drv
building path(s) ‘/nix/store/lhjddbjdkdzb47ksnibpvaq1iw68yrwz-bro-2.5.tar.gz’

trying http://www.bro.org/downloads/release/bro-2.5.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   260  100   260    0     0    361      0 --:--:-- --:--:-- --:--:--   708
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download bro-2.5.tar.gz from any mirror
builder for ‘/nix/store/1bqn5rl2nz1bhh5mikqwlnjqzhx1d3n1-bro-2.5.tar.gz.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/yqxv68xwsdzr6w3d47jgafbs88vf1sys-bro-2.5.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/yqxv68xwsdzr6w3d47jgafbs88vf1sys-bro-2.5.drv’ failed
```
