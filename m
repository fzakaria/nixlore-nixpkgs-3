From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "emulator" function to systems
Date: Tue, 13 Nov 2018 23:40:06 +0000
Message-ID: <50212.c438480741@nixpkgs.nixlore.dev>
In-Reply-To: <50212@nixpkgs.nixlore.dev>
References: <50212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50212#issuecomment-438480741
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50212&attempt_id=9b01d4ac-cbf9-4889-8a22-ad7016f38850)

Attempted: libxml2, qemu, talloc, unscd, vde2

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/4l7z42arkjbdhcvj1fxnms1gppyyaqgm-qemu-3.0.0.drv
waiting for locks or build slots...
/nix/store/sfvr5ib3yqyxj2vzr832in3dsihqsriy-libxml2-2.9.8-bin
/nix/store/5bw1y54qnssfrjzj7sp8j48ygqiigyc5-qemu-3.0.0
/nix/store/0hnlzq0rhnbiz6j2f1yjx3hhv91hx3x0-talloc-2.1.14
/nix/store/384xr2d5y2bshbyl28r7g20raj0r0j2l-unscd-0.53
/nix/store/6s5w6k37xg6qkssn24mdwgb4mwxfsz1v-vde2-2.3.2
```
