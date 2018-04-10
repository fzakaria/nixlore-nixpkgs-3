From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform_0_11: 0.11.5 -> 0.11.6
Date: Tue, 10 Apr 2018 09:37:46 +0000
Message-ID: <38675.c380037859@nixpkgs.nixlore.dev>
In-Reply-To: <38675@nixpkgs.nixlore.dev>
References: <38675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38675#issuecomment-380037859
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38675&attempt_id=7baa69a9-d482-457b-95d0-3d53127c7e02)

Attempted: terraform_0_11

Partial log (click to expand)
```
github.com/hashicorp/terraform/vendor/golang.org/x/text/transform
github.com/hashicorp/terraform/vendor/golang.org/x/text/unicode/bidi
github.com/hashicorp/terraform/vendor/github.com/hashicorp/go-cleanhttp
github.com/hashicorp/terraform/vendor/golang.org/x/text/unicode/norm
github.com/hashicorp/terraform/vendor/golang.org/x/text/secure/bidirule
github.com/hashicorp/terraform/vendor/golang.org/x/net/idna
github.com/hashicorp/terraform/svchost/auth
github.com/hashicorp/terraform/svchost/disco
builder for '/nix/store/10pf461sqhvar55gjbl59mlx19m0msyq-terraform-0.11.6.drv' failed with exit code 51
[31;1merror:[0m build of '/nix/store/10pf461sqhvar55gjbl59mlx19m0msyq-terraform-0.11.6.drv' failed
```
