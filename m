From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Sat, 21 Jul 2018 17:24:00 +0000
Message-ID: <43795.c406811132@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-406811132
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gabriel439 

```bash
$ bench './cachix --version'
benchmarking ./cachix --version
time                 52.99 ms   (49.53 ms .. 56.51 ms)
                     0.982 R²   (0.954 R² .. 0.996 R²)
mean                 51.37 ms   (49.28 ms .. 53.97 ms)
std dev              4.183 ms   (3.210 ms .. 5.326 ms)
variance introduced by outliers: 29% (moderately inflated)

$ bench './cachix-upx --version'
benchmarking ./cachix-upx --version
time                 88.26 ms   (82.51 ms .. 92.93 ms)
                     0.996 R²   (0.989 R² .. 0.999 R²)
mean                 93.80 ms   (91.46 ms .. 98.58 ms)
std dev              5.019 ms   (2.032 ms .. 8.197 ms)
variance introduced by outliers: 10% (moderately inflated)
```
