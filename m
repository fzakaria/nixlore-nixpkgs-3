From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfsprogs: fix cross compilation
Date: Thu, 29 Nov 2018 12:13:52 +0000
Message-ID: <51170.c442812205@nixpkgs.nixlore.dev>
In-Reply-To: <51170@nixpkgs.nixlore.dev>
References: <51170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51170#issuecomment-442812205
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51170&attempt_id=829d00cd-1847-4e97-bec3-08106a56b459)

Attempted: pkgsCross.aarch64-multiplatform.xfsprogs, xfsprogs

Partial log (click to expand)
```
cannot build derivation '/nix/store/ymgsxh7ln909jrpr9vbai7irsf3d3s73-ncurses-6.1-20181027-aarch64-unknown-linux-gnu.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/fa8yq4lb956fx9y4hb7vidiaacc61ja2-xfsprogs-4.14.0.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/dzj5g3lyqbwj899l86mavhaqyw253g3g-zlib-1.2.11-aarch64-unknown-linux-gnu.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8098ib2zfdjb943dwb2wlcksy86f6kff-cracklib-2.9.6-aarch64-unknown-linux-gnu.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/h5yvnc79ya3x8dp34sq7csyid7ryial7-readline-6.3p08-aarch64-unknown-linux-gnu.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/nhx4y3vny2l9ib7sl374bx8sxc9cjffh-linux-pam-1.3.0-aarch64-unknown-linux-gnu.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/rqlxwdv5dyhlmr9r2p76q50hlqx603ps-shadow-4.6-aarch64-unknown-linux-gnu.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/hbwwvqiqraiarfb9bb37myxx476zhwy9-util-linux-2.33-aarch64-unknown-linux-gnu.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/m6hchpgqp5gixgaal0gnj8sscpz3shvi-xfsprogs-4.14.0-aarch64-unknown-linux-gnu.drv': 10 dependencies couldn't be built
error: build of '/nix/store/fa8yq4lb956fx9y4hb7vidiaacc61ja2-xfsprogs-4.14.0.drv', '/nix/store/m6hchpgqp5gixgaal0gnj8sscpz3shvi-xfsprogs-4.14.0-aarch64-unknown-linux-gnu.drv' failed
```
