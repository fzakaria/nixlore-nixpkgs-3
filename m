From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform: update all providers and move nixos provider under terraform.withPlugins
Date: Wed, 19 Sep 2018 03:53:39 +0000
Message-ID: <46864.c422641918@nixpkgs.nixlore.dev>
In-Reply-To: <46864@nixpkgs.nixlore.dev>
References: <46864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46864#issuecomment-422641918
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46864&attempt_id=f5fb20e0-d161-4418-83ee-a204375245a2)

Attempted: terraform_0_10-full, terraform_0_11-full

Partial log (click to expand)
```
cannot build derivation '/nix/store/sglqjnxgai16w8mc23nlazij37znbx0z-terraform-provider-scaleway-1.6.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z4rnmi5xd81apvrpbzmfzbjs1jagfa0d-terraform-provider-spotinst-1.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bfzda2kmgdz07brb0fgl1rlqwmpnf0yw-terraform-provider-tfe-0.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z9rpy63d709smdry5xm64ldj8h4nww9r-terraform-provider-tls-1.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3h8yjkf77fpy6n0sl2xsh53vy1ashsy2-terraform-provider-vault-1.1.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/anzz3j0zqzgk07blmxw9691ggp95b9w0-terraform-provider-vsphere-1.8.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9bx6lhzrmnff1mwqvwwmpvydi2gyh4ys-tf-plugin-env.drv': 33 dependencies couldn't be built
cannot build derivation '/nix/store/szhrhy5s6wv17lc74sdvcm4dzalavh5i-terraform-0.10.8.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ysfa6hknr9w4h852hsdrxvigfx2hikw8-terraform-0.11.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/szhrhy5s6wv17lc74sdvcm4dzalavh5i-terraform-0.10.8.drv', '/nix/store/ysfa6hknr9w4h852hsdrxvigfx2hikw8-terraform-0.11.8.drv' failed
```
