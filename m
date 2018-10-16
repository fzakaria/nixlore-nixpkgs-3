From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmor: 2.12.0 -> 2.13.1
Date: Tue, 16 Oct 2018 11:22:23 +0000
Message-ID: <48550.c430200248@nixpkgs.nixlore.dev>
In-Reply-To: <48550@nixpkgs.nixlore.dev>
References: <48550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48550#issuecomment-430200248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48550&attempt_id=8ab06040-14af-4256-b8e5-a5fff8eaad7e)

Attempted: libvirt

The following builds were skipped because they don't evaluate on x86_64-darwin: systemd, runc, libguestfs, lxc, apparmor-parser

Partial log (click to expand)
```
cannot build derivation '/nix/store/na1m677g7g6w2f6kd20p2dhk9x6sadi0-libxml2-2.9.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/zvqp35shvl55yj1dfz8wfvm8q6j8z91n-autogen-5.18.12.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/0md94qwim378yzf2li5lfwy93g9vgixa-libarchive-3.3.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/d4igp1n81rs5b1q17d1psrxa226lycwq-libxslt-1.1.32.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/djjr5lyxkj2shbdrmgn0d32ndiy54bfa-xhtml1-20020801.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/254vdhqq1bvns1rln5snn8958m6h4jgf-cmake-3.12.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/091ayw06d1r5p67v7wbpiqvbmzik1sgg-gnutls-3.5.10.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/j5bii1mpfipdjp38s0j41f442wmkr7wx-yajl-2.1.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/dj10d77rw8gny2z3kj2iz6qi154wlwll-libvirt-4.7.0.drv': 18 dependencies couldn't be built
error: build of '/nix/store/dj10d77rw8gny2z3kj2iz6qi154wlwll-libvirt-4.7.0.drv' failed
```
