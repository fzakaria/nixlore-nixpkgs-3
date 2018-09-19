From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform: update all providers and move nixos provider under terraform.withPlugins
Date: Wed, 19 Sep 2018 00:34:57 +0000
Message-ID: <46864.c422605362@nixpkgs.nixlore.dev>
In-Reply-To: <46864@nixpkgs.nixlore.dev>
References: <46864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46864#issuecomment-422605362
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46864&attempt_id=a2e01f50-e87b-4c7e-b098-d9e328bcd7f8)

Attempted: terraform_0_10-full, terraform_0_11-full

Partial log (click to expand)
```
github.com/hashicorp/terraform/vendor/github.com/hashicorp/go-getter
github.com/hashicorp/terraform/plugin/discovery
github.com/hashicorp/terraform/config
github.com/hashicorp/terraform/config/module
github.com/hashicorp/terraform/terraform
github.com/hashicorp/terraform/plugin
github.com/hashicorp/terraform/tools/terraform-bundle
builder for '/nix/store/qcxl59pbsh5n4b9m88idc2w71rzry6q2-terraform-0.10.8.drv' failed with exit code 37
cannot build derivation '/nix/store/knfjv9asd9hsbpxb5hq5cld1s46anmzx-terraform-0.10.8.drv': 2 dependencies couldn't be built
error: build of '/nix/store/1l0p20m0hhbcflv4hwf80cl9cnmvhvgh-terraform-0.11.8.drv', '/nix/store/knfjv9asd9hsbpxb5hq5cld1s46anmzx-terraform-0.10.8.drv' failed
```
