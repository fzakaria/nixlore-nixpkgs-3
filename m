From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: 0.16.6 -> 0.17.2
Date: Sat, 10 Nov 2018 15:06:08 +0000
Message-ID: <50036.c437590116@nixpkgs.nixlore.dev>
In-Reply-To: <50036@nixpkgs.nixlore.dev>
References: <50036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50036#issuecomment-437590116
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50036&attempt_id=e2fadfd6-06ec-4da9-9948-7d70d11f8df4)

Attempted: terragrunt

Partial log (click to expand)
```
github.com/terraform-providers/terraform-provider-spotinst/vendor/github.com/hashicorp/terraform/config/module
github.com/terraform-providers/terraform-provider-spotinst/vendor/github.com/hashicorp/terraform/terraform
github.com/terraform-providers/terraform-provider-spotinst/vendor/github.com/hashicorp/terraform/helper/schema
github.com/terraform-providers/terraform-provider-spotinst/spotinst/commons
github.com/terraform-providers/terraform-provider-spotinst/spotinst/subscription
builder for '/nix/store/vdmmnbd46q7jfx00jci9vga3cnk0hvxp-terraform-provider-spotinst-1.4.0.drv' failed with exit code 13
cannot build derivation '/nix/store/w5khacvvvfz6jf0gpp7qq7a0pi9104nc-tf-plugin-env.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/3mvjz2jwb0qwfi9s5w69ff0j4lr9b98v-terraform-0.11.10.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6bvn8pqn9jczifw9qxh7nq9rkf7ldjvp-terragrunt-0.17.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6bvn8pqn9jczifw9qxh7nq9rkf7ldjvp-terragrunt-0.17.2.drv' failed
```
