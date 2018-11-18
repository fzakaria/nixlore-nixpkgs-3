From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python36Packages.qtconsole: 4.4.2 -> 4.4.3
Date: Sun, 18 Nov 2018 14:32:17 +0000
Message-ID: <50590.c439697298@nixpkgs.nixlore.dev>
In-Reply-To: <50590@nixpkgs.nixlore.dev>
References: <50590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50590#issuecomment-439697298
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50590&attempt_id=d9fa3730-c70c-48e9-be5e-359856867e2a)

Attempted: python36Packages.qtconsole

Partial log (click to expand)
```
copying path '/nix/store/zdi1z2mw9bcb1q22fpcxmrq2cma8kn9f-qtwebchannel-5.11.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ap32w43s3fhd88nxq85zd6lljwgxzf77-qtlocation-5.11.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ll2k2bzkmpgmydxg1mgps17iqs15dxp0-python3.6-ipykernel-4.8.2' from 'https://cache.nixos.org'...
copying path '/nix/store/qza49451vzj6zicxklxdbhv8xffscq7n-qtwebengine-5.11.1-dev' from 'https://cache.nixos.org'...
warning: unable to download 'https://cache.nixos.org/nar/1p0khxqjn39cjddyp3bdq7mdbw5jrfl88kbk1x5w70nl221bdid7.nar.xz': HTTP error 503; retrying in 270 ms
error 7 while decompressing xz file
cannot build derivation '/nix/store/sjzm0a48420kkaq3752wai22ynr7yai0-qtwebkit-5.212-alpha-01-26-2018.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/n9gdq7i8jq2j0f32qjgjfmy81f458czs-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lxpxs7bd803c6qq9nsid78xgmdxc730b-python3.6-qtconsole-4.4.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/lxpxs7bd803c6qq9nsid78xgmdxc730b-python3.6-qtconsole-4.4.3.drv' failed
```
