From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prosody: add user/group options, fix pidfile path
Date: Fri, 13 Apr 2018 09:47:18 +0000
Message-ID: <38820.c381084654@nixpkgs.nixlore.dev>
In-Reply-To: <38820@nixpkgs.nixlore.dev>
References: <38820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38820#issuecomment-381084654
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38820&attempt_id=89dddab0-960b-4a7f-bfae-7965b613da38)

Attempted: tests.prosody

Partial log (click to expand)
```
building path(s) ‘/nix/store/005gypcy0fqpzsrkfvpqfkzxz8fv9dwi-etc’
building path(s) ‘/nix/store/p5gshmjb1m7kf47y94yar6cijkrdjnhs-nixos-system-machine-18.09.git.f7fdeaf’
building path(s) ‘/nix/store/40w1d9khqv1v622jg574nw3z7k5c6w92-closure-info’
/nix/store/aj9rz4k3xvg8q9fzqfnb0q123707zp0n-builder: line 1: .attrs.sh: No such file or directory
builder for ‘/nix/store/2g4pspqm1dpw2262rqwkzh34x3i40q69-closure-info.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/c5s0dp21mk9pl2nz1kaf7jdnybs7f13l-run-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/bdbv1466rpl66h9d8shf1s96pmx7lyy1-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/v7qsizw9vxfjn61pjmz7p90sj1sqkm38-nixos-test-driver-prosody.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/n74kisayrc2q0fcmlrrl64f32py360r8-vm-test-run-prosody.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/n74kisayrc2q0fcmlrrl64f32py360r8-vm-test-run-prosody.drv’ failed
```
