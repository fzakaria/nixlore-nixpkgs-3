From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform_0_11: 0.11.7 -> 0.11.8
Date: Thu, 16 Aug 2018 19:29:46 +0000
Message-ID: <45117.c413658704@nixpkgs.nixlore.dev>
In-Reply-To: <45117@nixpkgs.nixlore.dev>
References: <45117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45117#issuecomment-413658704
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45117&attempt_id=a9882c5a-5398-42c6-94e4-8c50210103fa)

Attempted: terraform_0_11

Partial log (click to expand)
```
github.com/hashicorp/terraform/vendor/github.com/hashicorp/go-getter
github.com/hashicorp/terraform/plugin/discovery
github.com/hashicorp/terraform/moduledeps
github.com/hashicorp/terraform/config
github.com/hashicorp/terraform/config/module
github.com/hashicorp/terraform/terraform
github.com/hashicorp/terraform/plugin
github.com/hashicorp/terraform/tools/terraform-bundle
builder for '/nix/store/15nj1f41c96bakvqrvnxglpk65a3w1yh-terraform-0.11.8.drv' failed with exit code 44
error: build of '/nix/store/15nj1f41c96bakvqrvnxglpk65a3w1yh-terraform-0.11.8.drv' failed
```
