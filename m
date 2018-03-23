From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-gtk: fix symlink errors, add withPolkit option
Date: Fri, 23 Mar 2018 13:47:27 +0000
Message-ID: <37184.c375669916@nixpkgs.nixlore.dev>
In-Reply-To: <37184@nixpkgs.nixlore.dev>
References: <37184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37184#issuecomment-375669916
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37184&attempt_id=1621c88a-94a0-4d6a-a5d8-21786af8dc0a)

Attempted: spice-gtk

Partial log (click to expand)
```

make[3]: *** [Makefile:448: install-policyDATA] Error 1
make[3]: Leaving directory '/tmp/nix-build-spice-gtk-0.34.drv-0/spice-gtk-0.34/data'
make[2]: *** [Makefile:541: install-am] Error 2
make[2]: Leaving directory '/tmp/nix-build-spice-gtk-0.34.drv-0/spice-gtk-0.34/data'
make[1]: *** [Makefile:627: install-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-spice-gtk-0.34.drv-0/spice-gtk-0.34'
make: *** [Makefile:929: install] Error 2
builder for ‘/nix/store/kz1j4v45aq0i4czd4bljjj2p19z8fdbz-spice-gtk-0.34.drv’ failed with exit code 2
error: build of ‘/nix/store/kz1j4v45aq0i4czd4bljjj2p19z8fdbz-spice-gtk-0.34.drv’ failed
```
