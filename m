From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform_0_11: 0.11.5 -> 0.11.6
Date: Tue, 10 Apr 2018 09:19:12 +0000
Message-ID: <38675.c380032347@nixpkgs.nixlore.dev>
In-Reply-To: <38675@nixpkgs.nixlore.dev>
References: <38675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38675#issuecomment-380032347
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38675&attempt_id=986408b5-5cc0-4175-89cc-c120ccbb7206)

Attempted: terraform_0_11

Partial log (click to expand)
```
github.com/hashicorp/terraform/vendor/github.com/zclconf/go-cty/cty/set
github.com/hashicorp/terraform/vendor/github.com/hashicorp/go-multierror
github.com/hashicorp/terraform/vendor/golang.org/x/text/unicode/norm
github.com/hashicorp/terraform/vendor/github.com/zclconf/go-cty/cty
github.com/hashicorp/terraform/vendor/github.com/zclconf/go-cty/cty/function
github.com/hashicorp/terraform/vendor/github.com/zclconf/go-cty/cty/convert
github.com/hashicorp/terraform/vendor/github.com/hashicorp/hcl2/hcl
github.com/hashicorp/terraform/tfdiags
builder for '/nix/store/10pf461sqhvar55gjbl59mlx19m0msyq-terraform-0.11.6.drv' failed with exit code 50
[31;1merror:[0m build of '/nix/store/10pf461sqhvar55gjbl59mlx19m0msyq-terraform-0.11.6.drv' failed
```
