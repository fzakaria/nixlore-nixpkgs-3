From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] terraform-providers.sumologic: init at 0.2.1
Date: Sat, 10 Nov 2018 20:58:07 +0000
Message-ID: <50047.c437620746@nixpkgs.nixlore.dev>
In-Reply-To: <50047@nixpkgs.nixlore.dev>
References: <50047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50047#issuecomment-437620746
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50047&attempt_id=e43d1a71-1656-4e6d-bdbe-96e964697bc0)

Attempted: terraform-providers.sumologic

Partial log (click to expand)
```
        /nix/store/2jz7z8f6xnx1cv8vr6fmf21y96fg86ri-go-1.11/share/go/src/github.com/hashicorp/terraform/helper/schema (from $GOROOT)
        /build/go/src/github.com/hashicorp/terraform/helper/schema (from $GOPATH)
go/src/github.com/sumologic/sumologic-terraform-provider/sumologic/resource_sumologic_polling_source.go:8:2: cannot find package "github.com/hashicorp/terraform/helper/validation" in any of:
        /nix/store/2jz7z8f6xnx1cv8vr6fmf21y96fg86ri-go-1.11/share/go/src/github.com/hashicorp/terraform/helper/validation (from $GOROOT)
        /build/go/src/github.com/hashicorp/terraform/helper/validation (from $GOPATH)
go/src/github.com/sumologic/sumologic-terraform-provider/sumologic/provider.go:8:2: cannot find package "github.com/hashicorp/terraform/terraform" in any of:
        /nix/store/2jz7z8f6xnx1cv8vr6fmf21y96fg86ri-go-1.11/share/go/src/github.com/hashicorp/terraform/terraform (from $GOROOT)
        /build/go/src/github.com/hashicorp/terraform/terraform (from $GOPATH)
builder for '/nix/store/z3grdq5g8mr6fd8qx15fis68sxm7xm9w-sumologic-terraform-provider-0.1.0.drv' failed with exit code 2
error: build of '/nix/store/z3grdq5g8mr6fd8qx15fis68sxm7xm9w-sumologic-terraform-provider-0.1.0.drv' failed
```
