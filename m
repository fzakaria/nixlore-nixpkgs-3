From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: fix R_AARCH64_ABS32 on aarch64
Date: Tue, 17 Apr 2018 19:29:15 +0000
Message-ID: <39082.c382113281@nixpkgs.nixlore.dev>
In-Reply-To: <39082@nixpkgs.nixlore.dev>
References: <39082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39082#issuecomment-382113281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39082&attempt_id=9f4c1ac5-f6f0-4cba-9893-b1ff7acba70b)

Attempted: binutils

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/v2i6aizkicl868xh8q1f516hr3xx0g2x-coreutils-8.29.drv
  /nix/store/h6qmk9z5yvackwrb1gdz745nhnp5kcfy-binutils-wrapper-2.30.drv
waiting for locks or build slots...
/nix/store/lgcjzvmpvcpgbmaq74dyj26icq0mhbzp-binutils-wrapper-2.30
```
