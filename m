From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: add C++ compiler support for distutils
Date: Thu, 26 Apr 2018 23:22:34 +0000
Message-ID: <39576.c384818061@nixpkgs.nixlore.dev>
In-Reply-To: <39576@nixpkgs.nixlore.dev>
References: <39576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39576#issuecomment-384818061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39576&attempt_id=19906b4f-89d8-419d-9ba3-814806837ff3)

Attempted: python3

Partial log (click to expand)
```
strip is /nix/store/bbm9qyr0mbpy46nvsz27kb06v8z19bx0-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/8axs3yl256g4wpibm6p7iypv0r7cn4pg-curl-7.59.0-devdoc
building '/nix/store/d62swpidd2ipkyq9pqvmyhhn5rq79brb-python-3.x-distutils-C++.patch.drv'...

trying https://bugs.python.org/file47046/python-3.x-distutils-C++.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 10947  100 10947    0     0  26635      0 --:--:-- --:--:-- --:--:-- 26700
cannot build derivation '/nix/store/rr5bm03pza8qfn58bl14g382miwccbfy-python3-3.6.5.drv': 2 dependencies couldn't be built
error: build of '/nix/store/rr5bm03pza8qfn58bl14g382miwccbfy-python3-3.6.5.drv' failed
```
