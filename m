From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.tflearn: 0.2.1 -> 0.3.2
Date: Wed, 05 Sep 2018 16:33:10 +0000
Message-ID: <46102.c418796177@nixpkgs.nixlore.dev>
In-Reply-To: <46102@nixpkgs.nixlore.dev>
References: <46102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46102#issuecomment-418796177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46102&attempt_id=064ebcfc-53ab-4e82-9662-7bb4f6301a60)

Attempted: pythonPackages.tflearn, python3Packages.tflearn

Partial log (click to expand)
```
building
installing
/build/dist /build
tensorflow-1.9.0-cp27-none-linux_x86_64.whl is not a supported wheel on this platform.
builder for '/nix/store/wb18s90fhk0v6cwckqnjki3yi3qfc80h-python2.7-tensorflow-1.9.0.drv' failed with exit code 1
cannot build derivation '/nix/store/17hc9dc57gi2k26bysizmyfahx9xrd9d-python2.7-tflearn-0.3.2.drv': 1 dependencies couldn't be built
tensorflow-1.9.0-cp36-cp36m-linux_x86_64.whl is not a supported wheel on this platform.
builder for '/nix/store/n70pxmlh7kipxx33za1bpl0sr0cfgr6x-python3.6-tensorflow-1.9.0.drv' failed with exit code 1
cannot build derivation '/nix/store/dygfxx7alf20jlb6yb8lg4d8vvljpyyg-python3.6-tflearn-0.3.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/17hc9dc57gi2k26bysizmyfahx9xrd9d-python2.7-tflearn-0.3.2.drv', '/nix/store/dygfxx7alf20jlb6yb8lg4d8vvljpyyg-python3.6-tflearn-0.3.2.drv' failed
```
