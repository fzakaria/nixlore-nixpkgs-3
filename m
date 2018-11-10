From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] terraform-providers.sumologic: init at 0.2.1
Date: Sat, 10 Nov 2018 20:58:16 +0000
Message-ID: <50047.c437620758@nixpkgs.nixlore.dev>
In-Reply-To: <50047@nixpkgs.nixlore.dev>
References: <50047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50047#issuecomment-437620758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50047&attempt_id=2b86c1c1-fa22-422e-876d-fc775d273f30)

Attempted: terraform-providers.sumologic

Partial log (click to expand)
```
        /nix/store/g0qnlxjw2qs7rk0aamicy8z3x62pcrx8-go-1.11/share/go/src/github.com/hashicorp/terraform/helper/schema (from $GOROOT)
        /build/go/src/github.com/hashicorp/terraform/helper/schema (from $GOPATH)
go/src/github.com/sumologic/sumologic-terraform-provider/sumologic/resource_sumologic_polling_source.go:8:2: cannot find package "github.com/hashicorp/terraform/helper/validation" in any of:
        /nix/store/g0qnlxjw2qs7rk0aamicy8z3x62pcrx8-go-1.11/share/go/src/github.com/hashicorp/terraform/helper/validation (from $GOROOT)
        /build/go/src/github.com/hashicorp/terraform/helper/validation (from $GOPATH)
go/src/github.com/sumologic/sumologic-terraform-provider/sumologic/provider.go:8:2: cannot find package "github.com/hashicorp/terraform/terraform" in any of:
        /nix/store/g0qnlxjw2qs7rk0aamicy8z3x62pcrx8-go-1.11/share/go/src/github.com/hashicorp/terraform/terraform (from $GOROOT)
        /build/go/src/github.com/hashicorp/terraform/terraform (from $GOPATH)
builder for '/nix/store/0440x8p5w2z4qplw5bz6rnc7xizgjlyp-sumologic-terraform-provider-0.1.0.drv' failed with exit code 2
error: build of '/nix/store/0440x8p5w2z4qplw5bz6rnc7xizgjlyp-sumologic-terraform-provider-0.1.0.drv' failed
```
