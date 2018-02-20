From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: Unbreak initial database creation
Date: Tue, 20 Feb 2018 21:29:03 +0000
Message-ID: <35241.c367126090@nixpkgs.nixlore.dev>
In-Reply-To: <35241@nixpkgs.nixlore.dev>
References: <35241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35241#issuecomment-367126090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35241&attempt_id=fe545d6c-7c6b-448f-91d9-99d115ef51fa)

Partial log (click to expand)
```
building '/nix/store/jf24klfr7nslnc9zg8ia2y5fw54idqkf-unit-mysql.service.drv'...
cannot build derivation '/nix/store/xmjh9dhnb572ww7p8k4agbl9jw26krn4-system-units.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/3yplwj241qczx8pjaf9pj5zqq2j61nbk-etc.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/qgk765q7vnxwznrhwpa1k9pz00q6qkbp-nixos-system-master--18.03.git.0b39373.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/d10lda88pcmjmbapmn6vcf1vldil09zf-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/a1fzy7c00wa68b7pw82flry640h3fh6a-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/020jikj8ky7fx4959w9zipinylvmzg50-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bzdqqkw7s43bram2a3ck2lsq2rj3w38x-nixos-test-driver-mysql.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jjpx3qrx6fflf5f53kgiixjggrx6nmw8-vm-test-run-mysql.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/jjpx3qrx6fflf5f53kgiixjggrx6nmw8-vm-test-run-mysql.drv' failed
```
