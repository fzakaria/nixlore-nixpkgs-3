From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Terraform 0.12.0-alpha2
Date: Mon, 19 Nov 2018 20:47:13 +0000
Message-ID: <50781.c440036269@nixpkgs.nixlore.dev>
In-Reply-To: <50781@nixpkgs.nixlore.dev>
References: <50781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50781#issuecomment-440036269
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50781&attempt_id=82aa398a-ae80-49b1-9b72-7939c51cc171)

Attempted: terraform, terraform_0_12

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
