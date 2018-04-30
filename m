From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.886 -> 0.8.929
Date: Mon, 30 Apr 2018 23:14:05 +0000
Message-ID: <39763.c385556062@nixpkgs.nixlore.dev>
In-Reply-To: <39763@nixpkgs.nixlore.dev>
References: <39763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39763#issuecomment-385556062
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39763&attempt_id=110eeb0a-f425-4043-abd6-d5a6241747fa)

Attempted: jackett

Partial log (click to expand)
```
  CC       os.lo
  CCLD     libikvm-native.la
ar: `u' modifier ignored since `D' is the default (see `U')
make[2]: Leaving directory '/build/mono-5.0.1.1/ikvm-native'
Making all in support
make[2]: Entering directory '/build/mono-5.0.1.1/support'
  CC       errno.lo
building of '/nix/store/360dra8k8syf5rz732dp58l7vd3w3yyv-mono-5.0.1.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/782p5vlb3qmx9ywjjiih1fmv0fp0am5k-jackett-0.8.929.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/782p5vlb3qmx9ywjjiih1fmv0fp0am5k-jackett-0.8.929.drv' failed
```
