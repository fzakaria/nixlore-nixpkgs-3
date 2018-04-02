From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add user channels to the default nix path
Date: Mon, 02 Apr 2018 19:26:55 +0000
Message-ID: <38351.c378018365@nixpkgs.nixlore.dev>
In-Reply-To: <38351@nixpkgs.nixlore.dev>
References: <38351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38351#issuecomment-378018365
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38351&attempt_id=57815a96-3fb7-48cc-b864-1e7da4597472)

Attempted: tests.env

Partial log (click to expand)
```
building path(s) ‘/nix/store/924y1y6zavi47a5zgnp7c9hwrvj30c7g-etc’
building path(s) ‘/nix/store/h6nvqbzmx4rv5jwrjq10j6c8r071k3cg-nixos-system-machine-18.09.git.8bc041f’
building path(s) ‘/nix/store/ydxvkq2pwz8xqvnpm1l64g02vhy8yx7c-closure-info’
/nix/store/aj9rz4k3xvg8q9fzqfnb0q123707zp0n-builder: line 1: .attrs.sh: No such file or directory
builder for ‘/nix/store/8m7ldmmcp37xizsqzpf78basgwm109s4-closure-info.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/gzv0rs1ygn1nbhnbvc5x0il0k6h150pq-run-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/jsm2y9p2xv68jvcsyxg5mq279lpkq0w1-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/hcgw2xv73a4rmdkyxir1gzd2waw5mdcc-nixos-test-driver-environment.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/532v3wbg7q7agn1p58cyjrnbapwapanx-vm-test-run-environment.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/532v3wbg7q7agn1p58cyjrnbapwapanx-vm-test-run-environment.drv’ failed
```
