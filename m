From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gin-config: init
Date: Thu, 08 Nov 2018 14:23:06 +0000
Message-ID: <49676.c437010184@nixpkgs.nixlore.dev>
In-Reply-To: <49676@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676#issuecomment-437010184
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49676&attempt_id=85ea16ee-785c-455e-ba43-86e8ab97671b)

Attempted: pythonPackages.gin-config, python3Packages.gin-config

Partial log (click to expand)
```
building
installing
/build/dist /build
tensorflow-1.11.0-cp36-cp36m-linux_x86_64.whl is not a supported wheel on this platform.
tensorflow-1.11.0-cp27-none-linux_x86_64.whl is not a supported wheel on this platform.
builder for '/nix/store/ckbc6szxzz5nkfkila5d127bbfzjz7lv-python3.6-tensorflow-1.11.0.drv' failed with exit code 1
cannot build derivation '/nix/store/xryag5wr57q606gdvja7i38fskqrk274-python3.6-gin-config-0.1.1.2.drv': 1 dependencies couldn't be built
builder for '/nix/store/6nxd184vxni0y9qqm4jbypnm0yfnvw0g-python2.7-tensorflow-1.11.0.drv' failed with exit code 1
cannot build derivation '/nix/store/vz5r4si1gc0pj4ydfdwx1x70hnyaq5j1-python2.7-gin-config-0.1.1.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/vz5r4si1gc0pj4ydfdwx1x70hnyaq5j1-python2.7-gin-config-0.1.1.2.drv', '/nix/store/xryag5wr57q606gdvja7i38fskqrk274-python3.6-gin-config-0.1.1.2.drv' failed
```
