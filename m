From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drone: 0.8.6 -> 1.3.1
Date: Sun, 08 Sep 2019 16:31:25 +0000
Message-ID: <68271.c529218803@nixpkgs.nixlore.dev>
In-Reply-To: <68271@nixpkgs.nixlore.dev>
References: <68271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68271#issuecomment-529218803
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.13:

```
hash mismatch in fixed-output derivation '/nix/store/pv8dplcwn6yg7qzi1i0dx5qscrn12bmj-drone.io-1.3.1-go-modules':
  wanted: sha256:09mg1lrq93jpl98yp51mpqziarl5dgwm3ifi7f16lchvyy192k3f
  got:    sha256:128nnn8axnr30y3r46d11g8qznbsg82z2qw9qbxkq3bja6nz8fn2
cannot build derivation '/nix/store/hyp6420dgbcw3abh4n5f04jbdlwqn64a-drone.io-1.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r43fl2f7nx2876p2zcg2pm37kklpjzlq-env.drv': 1 dependencies couldn't be built
```
