From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libva{,-utils}: 2.1.0 -> 2.3.0, bump vaapiIntel to 2.2.0 since no 2.3.0
Date: Thu, 15 Nov 2018 07:13:17 +0000
Message-ID: <49493.c438940906@nixpkgs.nixlore.dev>
In-Reply-To: <49493@nixpkgs.nixlore.dev>
References: <49493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49493#issuecomment-438940906
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49493&attempt_id=d8ea1d02-41ee-46b4-b808-45032b6a219f)

Attempted: intel-gpu-tools, libva, libva-utils, vaapiIntel

Partial log (click to expand)
```
cannot build derivation '/nix/store/rnszq0rbkjx4q7invz20dq6z2k0qvyqp-python2.7-Mako-1.0.7.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/salrw181ialk60wmqick58k0zb7s03wx-llvm-6.0.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/1a33jd3cd78hjhkig197m7b3acgki67w-mesa-noglu-18.2.4.drv': 36 dependencies couldn't be built
cannot build derivation '/nix/store/a6cxh1hlr92kbd99y0yl82vdpqbcsja4-libGL-1.0.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/9rlrdfqyd861nyq4hyfzfian9k6b2b5r-cairo-1.16.0.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/l17n5jhlfkh8v7qadchwmlr52fy0s15m-libva-2.3.0.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/bj12zii3yxc9qc471qmsq2fz930vsc3s-intel-gpu-tools-1.23.drv': 22 dependencies couldn't be built
cannot build derivation '/nix/store/5n2i4gr6flxavxp07ihrdnpk58zawa2p-libva-utils-2.3.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/w0phsv57frh1rml2zavll0z88ly6jjwd-intel-vaapi-driver-2.2.0.drv': 14 dependencies couldn't be built
error: build of '/nix/store/5n2i4gr6flxavxp07ihrdnpk58zawa2p-libva-utils-2.3.0.drv', '/nix/store/bj12zii3yxc9qc471qmsq2fz930vsc3s-intel-gpu-tools-1.23.drv', '/nix/store/l17n5jhlfkh8v7qadchwmlr52fy0s15m-libva-2.3.0.drv', '/nix/store/w0phsv57frh1rml2zavll0z88ly6jjwd-intel-vaapi-driver-2.2.0.drv' failed
```
