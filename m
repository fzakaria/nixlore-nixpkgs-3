From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform_0_11: 0.11.6 -> 0.11.7
Date: Sun, 20 May 2018 19:21:46 +0000
Message-ID: <40819.c390504888@nixpkgs.nixlore.dev>
In-Reply-To: <40819@nixpkgs.nixlore.dev>
References: <40819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40819#issuecomment-390504888
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40819&attempt_id=47259448-71a1-4449-80c7-b7557568b8ab)

Attempted: terragrunt

The following builds were skipped because they don't evaluate on aarch64-linux: terraform0_11, terraform0_11-full

Partial log (click to expand)
```
github.com/hashicorp/terraform/vendor/github.com/aws/aws-sdk-go/service/s3
github.com/hashicorp/terraform/vendor/github.com/aws/aws-sdk-go/aws/credentials/stscreds
github.com/hashicorp/terraform/vendor/github.com/aws/aws-sdk-go/aws/session
github.com/hashicorp/terraform/vendor/github.com/hashicorp/go-getter
github.com/hashicorp/terraform/plugin/discovery
github.com/hashicorp/terraform/moduledeps
builder for '/nix/store/1aakrdqzc6vcdic64qlid7v4bhh5p7xp-terraform-0.11.7.drv' failed with exit code 44
cannot build derivation '/nix/store/rqv89bsp6nm9144ys6664ch5n2wqqxzw-terraform-0.11.7-with-plugins.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1dyjc215xl1q963jgram3w3w8pm18z9n-terragrunt-0.14.6.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/1dyjc215xl1q963jgram3w3w8pm18z9n-terragrunt-0.14.6.drv' failed
```
