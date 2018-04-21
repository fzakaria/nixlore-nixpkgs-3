From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-wrapper: fix icon linking
Date: Sat, 21 Apr 2018 22:19:28 +0000
Message-ID: <39315.c383336092@nixpkgs.nixlore.dev>
In-Reply-To: <39315@nixpkgs.nixlore.dev>
References: <39315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39315#issuecomment-383336092
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39315&attempt_id=d9c96426-93c1-442e-be1d-9786df27dcc8)

Attempted: firefox-esr, firefox

Partial log (click to expand)
```
  /nix/store/zc0qa5ycn72vhjvq5glqf8hb8w5sq50x-adwaita-icon-theme-3.28.0
copying path '/nix/store/zc0qa5ycn72vhjvq5glqf8hb8w5sq50x-adwaita-icon-theme-3.28.0' from 'https://cache.nixos.org'...
copying path '/nix/store/v11ahm04zj4dzl7l0jfq1i10i2z2gy86-libcanberra-0.30' from 'https://cache.nixos.org'...
copying path '/nix/store/mnapgaq40ypbs2b4pirkrcd7ngrxlx6w-libnotify-0.7.7' from 'https://cache.nixos.org'...
copying path '/nix/store/7kjp1yw1i0nzyf4rpmzxmlmv6d1zc2kx-firefox-esr-unwrapped-52.7.3esr' from 'https://cache.nixos.org'...
copying path '/nix/store/cy1kq59gs44v3clnwgxgxj3a45q3vg3r-firefox-unwrapped-59.0.2' from 'https://cache.nixos.org'...
building '/nix/store/8yy7zk14nw57aj4cpnj2a4l05y1b9ihr-firefox-59.0.2.drv'...
building '/nix/store/a5a2wcs288rdcsi4zppnfaz3bdciwn7l-firefox-52.7.3esr.drv'...
/nix/store/qn90rymmpfn4dclnlxp63hcc1xrplsr5-firefox-52.7.3esr
/nix/store/m7j86jh7nzkjxzfz1xsa2xiv9rwirvj6-firefox-59.0.2
```
