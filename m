From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot module: test dovecot's LDA
Date: Thu, 12 Apr 2018 09:56:27 +0000
Message-ID: <38816.c380746578@nixpkgs.nixlore.dev>
In-Reply-To: <38816@nixpkgs.nixlore.dev>
References: <38816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38816#issuecomment-380746578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38816&attempt_id=55bf6bcd-65c3-44d6-b545-1822388c6db5)

Attempted: tests.dovecot

Partial log (click to expand)
```
building path(s) ‘/nix/store/piydva5j0ylfnzdgch61my9mv0l9a4zb-etc’
building path(s) ‘/nix/store/2v5a1p3srl9ywzxg7xhip458qfrh5gwd-nixos-system-machine-18.09.git.b8c6b1e’
building path(s) ‘/nix/store/p2702lzga15qbldibns8wqbhwcp114a8-closure-info’
/nix/store/aj9rz4k3xvg8q9fzqfnb0q123707zp0n-builder: line 1: .attrs.sh: No such file or directory
builder for ‘/nix/store/0i77mncz38k2js43hsmgjnmksl4cqgzp-closure-info.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/cdmnnqdpg0bcfxcg19vq4dgrlxp084gg-run-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/v72aaf92gdnm1k74ncpwi8y8bz2r4443-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/is2hijypr807ba33j2llj4s55nzc38ya-nixos-test-driver-dovecot.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/wm8hz3avrmd0vj4j6v66dwzr6jnyfw22-vm-test-run-dovecot.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/wm8hz3avrmd0vj4j6v66dwzr6jnyfw22-vm-test-run-dovecot.drv’ failed
```
