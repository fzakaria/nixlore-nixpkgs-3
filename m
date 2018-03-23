From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 18.02 -> 18.03
Date: Fri, 23 Mar 2018 21:47:44 +0000
Message-ID: <37713.c375807230@nixpkgs.nixlore.dev>
In-Reply-To: <37713@nixpkgs.nixlore.dev>
References: <37713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37713#issuecomment-375807230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37713&attempt_id=850a28c9-4dc8-41d1-bd8e-f484af1e4cd3)

Attempted: tests.docker

Partial log (click to expand)
```
building path(s) ‘/nix/store/i2dlm1nfndin4d1rgyw58447kv0xa8y7-etc’
building path(s) ‘/nix/store/fffh6hnpapqcmhk3machy0q77r3s0ax8-nixos-system-docker-18.09.git.b072dcf’
building path(s) ‘/nix/store/9m3vkad4b97dpimcp0kbl8g3jmlqkmv0-closure-info’
/nix/store/aj9rz4k3xvg8q9fzqfnb0q123707zp0n-builder: line 1: .attrs.sh: No such file or directory
builder for ‘/nix/store/35c5pjd1jhd35ll6r05ifp9ivhqdsh16-closure-info.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/hrd49c5pxgs3zz9ilhd7hsgnn2ibyhxp-run-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/19wjy81wp28aj6nqqcafjqdhsgjhgssf-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/c44grw7r4k66z1yb2bycm3sr9plrk5s8-nixos-test-driver-docker.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/3wv3lp9igjw7a9azr2qp4jq85zp7np9d-vm-test-run-docker.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/3wv3lp9igjw7a9azr2qp4jq85zp7np9d-vm-test-run-docker.drv’ failed
```
