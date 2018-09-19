From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform: update all providers and move nixos provider under terraform.withPlugins
Date: Wed, 19 Sep 2018 17:14:44 +0000
Message-ID: <46864.c422884828@nixpkgs.nixlore.dev>
In-Reply-To: <46864@nixpkgs.nixlore.dev>
References: <46864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46864#issuecomment-422884828
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46864&attempt_id=e44b6d9f-25cf-4033-b814-e2d3175c273c)

Attempted: terraform_0_10-full, terraform_0_11-full

Partial log (click to expand)
```
github.com/hashicorp/terraform/vendor/github.com/hashicorp/go-plugin
github.com/hashicorp/terraform/vendor/github.com/hashicorp/go-getter
github.com/hashicorp/terraform/tools/terraform-bundle
github.com/hashicorp/terraform/tools/terraform-bundle/e2etest
go build github.com/hashicorp/terraform/tools/terraform-bundle/e2etest: no non-test Go files in /build/go/src/github.com/hashicorp/terraform/tools/terraform-bundle/e2etest
github.com/hashicorp/terraform/vendor/github.com/hashicorp/go-version
github.com/hashicorp/terraform/version
builder for '/nix/store/qcxl59pbsh5n4b9m88idc2w71rzry6q2-terraform-0.10.8.drv' failed with exit code 1
cannot build derivation '/nix/store/knfjv9asd9hsbpxb5hq5cld1s46anmzx-terraform-0.10.8.drv': 2 dependencies couldn't be built
error: build of '/nix/store/1l0p20m0hhbcflv4hwf80cl9cnmvhvgh-terraform-0.11.8.drv', '/nix/store/knfjv9asd9hsbpxb5hq5cld1s46anmzx-terraform-0.10.8.drv' failed
```
