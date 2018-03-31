From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epoxy: explicitly search libGL path as fallback
Date: Sat, 31 Mar 2018 07:24:59 +0000
Message-ID: <38168.c377673141@nixpkgs.nixlore.dev>
In-Reply-To: <38168@nixpkgs.nixlore.dev>
References: <38168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38168#issuecomment-377673141
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38168&attempt_id=6a93f07b-3c9a-4e69-8a2f-055c812cf4ef)

Attempted: tests.sddm, tests.slim

Partial log (click to expand)
```
building path(s) ‘/nix/store/rqp5z3kbkqyx2am6ajmvac770h99qjai-etc’
building path(s) ‘/nix/store/c3q3jv07zb2f8d9ypfglc8paglv0kh5k-nixos-system-machine-18.09.git.6318cbb’
building path(s) ‘/nix/store/krfyl16rgd6jvzmpxyapfj0b0wc0iq2c-closure-info’
/nix/store/aj9rz4k3xvg8q9fzqfnb0q123707zp0n-builder: line 1: .attrs.sh: No such file or directory
builder for ‘/nix/store/yvyngwcsd7sg366lja4jzyqaglcz9hqy-closure-info.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/xmw418wa8xi8m1h26v7w032jdfhwvc4h-run-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/aa0l95la1dgfah26zazjwf4g412lqq1b-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/z4rf3n2yv40j20zxsbivq043ac85flv8-nixos-test-driver-slim.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/fkx2lg7wfjdr0bdrrrfw9ya2m9x1diag-vm-test-run-slim.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/fkx2lg7wfjdr0bdrrrfw9ya2m9x1diag-vm-test-run-slim.drv’ failed
```
