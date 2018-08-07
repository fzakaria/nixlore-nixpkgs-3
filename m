From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arb: 2.13.0 -> 2.14.0
Date: Tue, 07 Aug 2018 11:10:13 +0000
Message-ID: <44600.c411020613@nixpkgs.nixlore.dev>
In-Reply-To: <44600@nixpkgs.nixlore.dev>
References: <44600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44600#issuecomment-411020613
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44600&attempt_id=43e05b96-e976-4435-aea6-19f433466fea)

Attempted: arb

Partial log (click to expand)
```
u_asymp....PASS
ei_series....PASS
chebyshev_t....PASS
pfq_series_direct....PASS
pfq_sum_rs....PASS
0f1....PASS
fresnel....PASS
erfc....PASS
building of '/nix/store/577cq1bbg2wp206fx8hipi0pkr03mf42-arb-2.14.0.drv' timed out after 3600 seconds
error: build of '/nix/store/577cq1bbg2wp206fx8hipi0pkr03mf42-arb-2.14.0.drv' failed
```
