From: "rened" <rened@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [WIP] julia 0.7
Date: Thu, 07 Jun 2018 08:34:12 +0000
Message-ID: <41499.c395339029@nixpkgs.nixlore.dev>
In-Reply-To: <41499@nixpkgs.nixlore.dev>
References: <41499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41499#issuecomment-395339029
X-GitHub-Login: rened
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash of one of the patches seems to be wrong:
```
trying https://raw.githubusercontent.com/JuliaLang/julia/v0.7.0-alpha/deps/patches/llvm-6.0-r327540.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3383  100  3383    0     0  12082      0 --:--:-- --:--:-- --:--:-- 12082
fixed-output derivation produced path '/nix/store/wicgqg6jr1nb71jl3kzw1rwb02j9339d-llvm-6.0-r327540.patch' with sha256 hash '17xm0fa84py13iq8vyn4mvf7swnn6p3qv5sflwgv9crjpcydymfp' instead of the expected hash '092mmma5xrjx1hkd4my81jgl5v43d56pj31q9avfw0d2a6g8fi1v'
cannot build derivation '/nix/store/60qk9zn0pr5f2l11ax66djayrly1z86b-llvm-6.0.0.drv': 1 dependencies couldn't be built

```
