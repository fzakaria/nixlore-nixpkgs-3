From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] terraform-providers.sumologic: init at 0.2.1
Date: Sat, 10 Nov 2018 20:58:23 +0000
Message-ID: <50047.c437620765@nixpkgs.nixlore.dev>
In-Reply-To: <50047@nixpkgs.nixlore.dev>
References: <50047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50047#issuecomment-437620765
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50047&attempt_id=ef87e588-e6f0-4cd0-8db5-ce700fa0ef0b)

Attempted: terraform-providers.sumologic

Partial log (click to expand)
```
        /nix/store/cxf6wlj8pyid9b8plxi6y2l0fqaq8dn4-go-1.11/share/go/src/github.com/hashicorp/terraform/helper/schema (from $GOROOT)
        /private/tmp/nix-build-sumologic-terraform-provider-0.1.0.drv-0/go/src/github.com/hashicorp/terraform/helper/schema (from $GOPATH)
go/src/github.com/sumologic/sumologic-terraform-provider/sumologic/resource_sumologic_polling_source.go:8:2: cannot find package "github.com/hashicorp/terraform/helper/validation" in any of:
        /nix/store/cxf6wlj8pyid9b8plxi6y2l0fqaq8dn4-go-1.11/share/go/src/github.com/hashicorp/terraform/helper/validation (from $GOROOT)
        /private/tmp/nix-build-sumologic-terraform-provider-0.1.0.drv-0/go/src/github.com/hashicorp/terraform/helper/validation (from $GOPATH)
go/src/github.com/sumologic/sumologic-terraform-provider/sumologic/provider.go:8:2: cannot find package "github.com/hashicorp/terraform/terraform" in any of:
        /nix/store/cxf6wlj8pyid9b8plxi6y2l0fqaq8dn4-go-1.11/share/go/src/github.com/hashicorp/terraform/terraform (from $GOROOT)
        /private/tmp/nix-build-sumologic-terraform-provider-0.1.0.drv-0/go/src/github.com/hashicorp/terraform/terraform (from $GOPATH)
builder for '/nix/store/yl51ikis0vrraaszkqbs6mf5xrgshc7i-sumologic-terraform-provider-0.1.0.drv' failed with exit code 2
error: build of '/nix/store/yl51ikis0vrraaszkqbs6mf5xrgshc7i-sumologic-terraform-provider-0.1.0.drv' failed
```
