From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform: update providers
Date: Fri, 03 Aug 2018 23:03:41 +0000
Message-ID: <44430.c410397481@nixpkgs.nixlore.dev>
In-Reply-To: <44430@nixpkgs.nixlore.dev>
References: <44430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44430#issuecomment-410397481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44430&attempt_id=eb9b63a6-0eba-415b-955d-acd32310a893)

Attempted: terraform_0_10-full, terraform-full, terragrunt, terraform-provider-libvirt

Partial log (click to expand)
```
github.com/hashicorp/terraform/config
github.com/hashicorp/terraform/config/module
github.com/hashicorp/terraform/tools/terraform-bundle
github.com/hashicorp/terraform/tools/terraform-bundle/e2etest
go build github.com/hashicorp/terraform/tools/terraform-bundle/e2etest: no non-test Go files in /build/go/src/github.com/hashicorp/terraform/tools/terraform-bundle/e2etest
github.com/hashicorp/terraform/vendor/github.com/hashicorp/go-version
github.com/hashicorp/terraform/version
builder for '/nix/store/jny80abii40851vmk1i7k0qaic8g80qf-terraform-0.10.8.drv' failed with exit code 1
cannot build derivation '/nix/store/zrccjk75ayaik3sz047mvxmx3vh967ws-terraform-0.10.8.drv': 2 dependencies couldn't be built
error: build of '/nix/store/8kxb3w1k0p75rl21dm0ggvzvgbsp10q1-terraform-provider-libvirt-0.4.drv', '/nix/store/jwmj3yvb6x37rmwxm8g0mjk58b2w5178-terragrunt-0.14.6.drv', '/nix/store/jy6kzc5kw4qip44bpbpk5x71bxbpiwdq-terraform-0.11.7.drv', '/nix/store/zrccjk75ayaik3sz047mvxmx3vh967ws-terraform-0.10.8.drv' failed
```
