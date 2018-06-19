From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.14.1 -> 1.15
Date: Tue, 19 Jun 2018 20:02:04 +0000
Message-ID: <42263.c398526566@nixpkgs.nixlore.dev>
In-Reply-To: <42263@nixpkgs.nixlore.dev>
References: <42263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42263#issuecomment-398526566
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42263&attempt_id=f352427b-0534-4b5b-b65c-d8f0444070ea)

Attempted: gdbm

Partial log (click to expand)
```
cannot build derivation '/nix/store/i0l4q32bq9z0gj7kf78wlc0aqs83mxi4-libev-4.24.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gib6zdn2myf66azsg39f3cj78bnxgy71-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/bkp6bsivy1n0j2bqiq48h06bxpj4djms-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/kxdrsdh1nw8p49qc50b81zq8xlyi0q9x-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/fc8mybnm4hwzcm1208i8mdw0g78ik1gg-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/0n6cq9xd3l5ld831gr70ydsbx8w925ms-nghttp2-1.32.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/8faf6iz9pbllxpgpwjdaydrwjvb2213p-curl-7.60.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/8k2apf8zajqf10hhhfywl35ws7ycqdjd-gdbm-1.15.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/axycylns4mhd9zr8a7p2l1prscz1zqvl-gdbm-1.15.drv': 3 dependencies couldn't be built
error: build of '/nix/store/axycylns4mhd9zr8a7p2l1prscz1zqvl-gdbm-1.15.drv' failed
```
