From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jalv: 1.6.2 -> 1.6.4
Date: Mon, 20 Jan 2020 15:40:06 +0000
Message-ID: <78101.c576327673@nixpkgs.nixlore.dev>
In-Reply-To: <78101@nixpkgs.nixlore.dev>
References: <78101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78101#issuecomment-576327673
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tried nixpkgs-review
 ```
hash mismatch in fixed-output derivation '/nix/store/0acdzh74xb5i6xxq3hpdvzvabm1mwv21-jalv-1.6.4.tar.bz2':
  wanted: sha256-St1eAfRxIlQ+go6Zsjh5rP66CDg9FPDWk6cOnRYUVOU=
  got:    sha256-wmvOLBbhA3hoe6J970l4pW09jJ5POtqy0Gfo9f2xjvM=
note: keeping build directory '/tmp/nix-build-jalv-1.6.4.tar.bz2.drv-0'
cannot build derivation '/nix/store/vq1w2g44b1wdx6dqaclnflq2fnw3lxrn-jalv-1.6.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gp761mz6q406av346njc73m7jvgfhcv3-env.drv': 1 dependencies couldn't be built
```
