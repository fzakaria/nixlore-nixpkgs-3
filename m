From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 4.6.3 -> 5.0.0
Date: Thu, 01 Mar 2018 18:57:59 +0000
Message-ID: <36175.c369693873@nixpkgs.nixlore.dev>
In-Reply-To: <36175@nixpkgs.nixlore.dev>
References: <36175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36175#issuecomment-369693873
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36175&attempt_id=94ae52b9-f8d8-40ca-baee-486b9344abbf)

Partial log (click to expand)
```
cannot build derivation '/nix/store/a72inypzm45mqzifks9z89fvfayr16rz-system-units.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/alkd3wyq91mr25sz6gw0y6m0y9y6wyl0-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4ppdbh925nbnf3vddml7cmzwwzy286af-etc.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/jwlin9q42fxzhv306wjhlymf3a41sl3d-nixos-system-machine-18.03.git.5ea2c87.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qpz6vxis6i2cfw9c8cig7pdnq987mxhh-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b27r7z6nh19j76s19mvxj66lwb7shnbx-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/215sh2jsw8ms0pv24blfb4b9917x4vn0-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/sq4r4ji16jriiwvc7knq5qln7x673fg0-nixos-test-driver-grafana.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/03nf0plc6n0wdqjp1lxpfw5k9mxhapym-vm-test-run-grafana.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/03nf0plc6n0wdqjp1lxpfw5k9mxhapym-vm-test-run-grafana.drv' failed
```
