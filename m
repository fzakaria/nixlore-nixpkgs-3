From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnu-config: Update, allowing hacks to be removed
Date: Thu, 10 May 2018 20:51:46 +0000
Message-ID: <40040.c388181964@nixpkgs.nixlore.dev>
In-Reply-To: <40040@nixpkgs.nixlore.dev>
References: <40040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40040#issuecomment-388181964
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40040&attempt_id=8cab0856-9ff9-4baf-b1d6-b53c9fce821a)

Attempted: binutils, gnu-config

Partial log (click to expand)
```
                                 Dload  Upload   Total   Spent    Left  Speed

trying http://git.savannah.gnu.org/cgit/config.git/plain/config.sub?id=b75cdc942a6172f63b34faf642b8c797239f6776
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 36408  100 36408    0     0  80548      0 --:--:-- --:--:-- --:--:-- 80370
100 44166  100 44166    0     0  79866      0 --:--:-- --:--:-- --:--:-- 79722
building '/nix/store/fvrhrf0hbg3dvqqzkmg5csymp4ir9n8d-gnu-config-2016-12-31.drv'...
/nix/store/w8c8szci956bi10m6fh8ad802qij6w3h-binutils-wrapper-2.30
/nix/store/s77lj02gpy4c284c46dpwh68sanhqqxp-gnu-config-2016-12-31
```
