From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arb: 2.8.1 -> 2.13.0
Date: Sun, 22 Apr 2018 22:55:59 +0000
Message-ID: <39346.c383418907@nixpkgs.nixlore.dev>
In-Reply-To: <39346@nixpkgs.nixlore.dev>
References: <39346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39346#issuecomment-383418907
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39346&attempt_id=3547b2ae-a62c-41f7-a6e5-161b20f0eb1a)

Attempted: arb

Partial log (click to expand)
```
legendre_p....PASS
chi_series....PASS
bessel_k....PASS
shi_series....PASS
laguerre_l....PASS
ci_series....PASS
jacobi_p....PASS
pfq....PASS
building of '/nix/store/r527cy1gvc8yp98d4sf3xf4x27m0yzym-arb-2.13.0.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/r527cy1gvc8yp98d4sf3xf4x27m0yzym-arb-2.13.0.drv' failed
```
