From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Terraform 0.12.0-alpha2
Date: Tue, 20 Nov 2018 10:25:27 +0000
Message-ID: <50781.c440222172@nixpkgs.nixlore.dev>
In-Reply-To: <50781@nixpkgs.nixlore.dev>
References: <50781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50781#issuecomment-440222172
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50781&attempt_id=908d7ebf-a62f-45c5-90e8-2e68e1447382)

Attempted: terraform, terraform_0_12, terragrunt

Partial log (click to expand)
```
github.com/hashicorp/terraform/registry/test
github.com/hashicorp/terraform/scripts
github.com/hashicorp/terraform/state/testdata
github.com/hashicorp/terraform/states/statemgr/testdata
github.com/hashicorp/terraform/svchost/auth/test-helper
github.com/hashicorp/terraform/tools/loggraphdiff
github.com/hashicorp/terraform/tools/terraform-bundle
github.com/hashicorp/terraform/tools/terraform-bundle/e2etest
builder for '/nix/store/ih3f17hlgyflh05gp5nzqpj1zzzzd2sj-terraform-0.12.0-alpha2.drv' failed with exit code 46
error: build of '/nix/store/ih3f17hlgyflh05gp5nzqpj1zzzzd2sj-terraform-0.12.0-alpha2.drv' failed
```
