From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnetfilter_conntrack: 1.0.6 -> 1.0.7
Date: Wed, 02 May 2018 23:31:03 +0000
Message-ID: <39884.c386152347@nixpkgs.nixlore.dev>
In-Reply-To: <39884@nixpkgs.nixlore.dev>
References: <39884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39884#issuecomment-386152347
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39884&attempt_id=e9dafd2c-090f-46e9-a6a5-c997101b5913)

Attempted: libnetfilter_conntrack

Partial log (click to expand)
```
cannot build derivation '/nix/store/gp0kvnkk27ab3lhx6m3lszynm3vznk82-ed-1.14.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0nfd48wwlav82q80kxpp0s32z2n0fijm-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/sxc9q9pr9w6adc0ajmzzbr4f012x80m3-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/b55x28ydn31fkysck9brnsklcgsp8qdd-patch-2.7.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/dc59vn74sq78q38wvcvrh6rhhwnxg2yw-stdenv-linux.drv': 24 dependencies couldn't be built
cannot build derivation '/nix/store/lvrvjmdgrrg8mz1q9q5yf8hjqvrhkkg8-libmnl-1.0.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bq6acm4m69lbhw7dn9zyqp0x2cq5mi70-libnfnetlink-1.0.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/c1m4ggc9cinfj7rhqpmrn1nhg4zqg9qb-pkg-config-0.29.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3mddhg1s9v9wkd9dbsq3fb0h8wz9vf3r-libnetfilter_conntrack-1.0.7.drv': 5 dependencies couldn't be built
error: build of '/nix/store/3mddhg1s9v9wkd9dbsq3fb0h8wz9vf3r-libnetfilter_conntrack-1.0.7.drv' failed
```
