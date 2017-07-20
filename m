From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnss-sdr: init at 0.0.9 (and patch armadillo's buildInputs)
Date: Thu, 20 Jul 2017 07:06:19 +0000
Message-ID: <27505.c316616136@nixpkgs.nixlore.dev>
In-Reply-To: <27505@nixpkgs.nixlore.dev>
References: <27505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27505#issuecomment-316616136
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Openblas includes an optimized implementation of Lapack. Opencv (with Openblas enabled) finds it:
```
...
--     Use Lapack:                  YES (/nix/store/priv29ycsiagyc4f9pamblym16v4az16-openblas-0.2.19/lib/libopenblas.so)
...
```
