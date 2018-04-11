From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools.pullImage: Skopeo pulls images by digest
Date: Wed, 11 Apr 2018 13:54:13 +0000
Message-ID: <38371.c380460184@nixpkgs.nixlore.dev>
In-Reply-To: <38371@nixpkgs.nixlore.dev>
References: <38371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38371#issuecomment-380460184
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38371&attempt_id=df6f9ec7-0683-47a1-9051-f5a411f373f5)

Attempted: tests.docker-tools

Partial log (click to expand)
```
Cooking the image...
Finished.
building path(s) ‘/nix/store/lmvi5jy5m17ziy8hn38wgy9mgbwda5as-closure-info’
/nix/store/aj9rz4k3xvg8q9fzqfnb0q123707zp0n-builder: line 1: .attrs.sh: No such file or directory
builder for ‘/nix/store/9akbgyhsi7mzmq8lhgq0n3qjzlnspqlf-closure-info.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/7m2418fiibkyh1xl5wxla54rpgh29jdy-run-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/18ak37v1wijghbwlradm8yx7fz73ycc4-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/lwqxzlhgjai7cwps2l9vmq6r9f644kpi-nixos-test-driver-docker-tools.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/ppk5jlmj0gf8n9r6lclk78xv0ihc0w6v-vm-test-run-docker-tools.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/ppk5jlmj0gf8n9r6lclk78xv0ihc0w6v-vm-test-run-docker-tools.drv’ failed
```
