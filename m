From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme service: generate a CA for self-signed certificate
Date: Thu, 05 Apr 2018 12:11:27 +0000
Message-ID: <38372.c378914822@nixpkgs.nixlore.dev>
In-Reply-To: <38372@nixpkgs.nixlore.dev>
References: <38372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38372#issuecomment-378914822
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38372&attempt_id=7d8b86ce-bc25-4796-8e4a-3b1cf345fe24)

Attempted: tests.acme

Partial log (click to expand)
```
building path(s) ‘/nix/store/9wylh3h3jawwkh8fl9n86ps6bhhary25-etc’
building path(s) ‘/nix/store/36b6xnw5czdv4ii7bvrrd8lhqp6446mq-nixos-system-letsencrypt-18.09.git.129dfe8’
building path(s) ‘/nix/store/vp5qns0wxbd7fhxzndicn9rbhzmx34pa-closure-info’
/nix/store/aj9rz4k3xvg8q9fzqfnb0q123707zp0n-builder: line 1: .attrs.sh: No such file or directory
builder for ‘/nix/store/i0dangqfm60204nq2nigf232j88myyy4-closure-info.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/7mcxgd7gck3mannmg4gsj4bh38vvcd23-run-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/pkg019k28f56lv87z06vr97x65y4n7b0-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/xm0nap8dcsqz0fvdnym0xpm3x11ndacn-nixos-test-driver-acme.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/wfs01vg45plkvwhh1lxfia7h9xf2wp4c-vm-test-run-acme.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/wfs01vg45plkvwhh1lxfia7h9xf2wp4c-vm-test-run-acme.drv’ failed
```
