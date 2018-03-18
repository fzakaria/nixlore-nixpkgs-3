From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luakit: init at 2018.08.10
Date: Sun, 18 Mar 2018 13:30:57 +0000
Message-ID: <37312.c373999365@nixpkgs.nixlore.dev>
In-Reply-To: <37312@nixpkgs.nixlore.dev>
References: <37312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37312#issuecomment-373999365
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37312&attempt_id=ccc16e06-b158-44ca-a20d-6ba1cae925f5)

Attempted: luakit

Partial log (click to expand)
```
checking for references to /build in /nix/store/w21npw1l649xlcac1kzna13c10z3kgyn-gst-plugins-good-1.12.3-dev...
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wsycxxpy4fin6rmfmx67n1b5pdzjww20-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/46dabb3yhvbzls28k7qhwvlxsm59sw04-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/mw87libhfziaf7cnc775qx6j3kgzra5g-gst-plugins-bad-1.12.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ghb2lx3ij1jyj0aa4v097pcxpyrrkk7p-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s0cxfqpsk6nxxkbbfbpwmid2g9862phk-geoclue-2.4.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g4vz8vxfsmksnk2xlcdjxdqm71wiccbk-webkitgtk-2.18.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xgz9cminyjq8npnwvq281zqh90dc7p3y-luakit-2017.08.10.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/xgz9cminyjq8npnwvq281zqh90dc7p3y-luakit-2017.08.10.drv' failed
```
