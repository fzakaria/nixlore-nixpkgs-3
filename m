From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform: update all providers and move nixos provider under terraform.withPlugins
Date: Tue, 18 Sep 2018 21:05:58 +0000
Message-ID: <46864.c422554753@nixpkgs.nixlore.dev>
In-Reply-To: <46864@nixpkgs.nixlore.dev>
References: <46864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46864#issuecomment-422554753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46864&attempt_id=3e506e09-d142-4df7-ab5f-daf2680993ef)

Attempted: terraform_0_10-full, terraform_0_11-full

Partial log (click to expand)
```
github.com/hashicorp/terraform/config
github.com/hashicorp/terraform/config/module
github.com/hashicorp/terraform/tools/terraform-bundle
github.com/hashicorp/terraform/tools/terraform-bundle/e2etest
go build github.com/hashicorp/terraform/tools/terraform-bundle/e2etest: no non-test Go files in /build/go/src/github.com/hashicorp/terraform/tools/terraform-bundle/e2etest
github.com/hashicorp/terraform/vendor/github.com/hashicorp/go-version
github.com/hashicorp/terraform/version
builder for '/nix/store/qcxl59pbsh5n4b9m88idc2w71rzry6q2-terraform-0.10.8.drv' failed with exit code 1
cannot build derivation '/nix/store/h9gb16aq4ipbpmxbxrirhjgs693k1ssk-terraform-0.10.8.drv': 2 dependencies couldn't be built
error: build of '/nix/store/h9gb16aq4ipbpmxbxrirhjgs693k1ssk-terraform-0.10.8.drv', '/nix/store/w41icv9x1wsj1paw1xyyw3cffchhazam-terraform-0.11.8.drv' failed
```
