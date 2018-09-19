From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform: update all providers and move nixos provider under terraform.withPlugins
Date: Wed, 19 Sep 2018 01:05:10 +0000
Message-ID: <46864.c422610771@nixpkgs.nixlore.dev>
In-Reply-To: <46864@nixpkgs.nixlore.dev>
References: <46864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46864#issuecomment-422610771
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46864&attempt_id=4c267218-7329-49fd-8f1f-427479f86c6a)

Attempted: terraform_0_10-full, terraform_0_11-full

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/sk5dmgb1vchm6qvzlr34l5lifsz7c1vn-terraform-provider-vsphere-1.8.1-bin/bin
patching script interpreter paths in /nix/store/sk5dmgb1vchm6qvzlr34l5lifsz7c1vn-terraform-provider-vsphere-1.8.1-bin
checking for references to /build in /nix/store/sk5dmgb1vchm6qvzlr34l5lifsz7c1vn-terraform-provider-vsphere-1.8.1-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
building '/nix/store/b8czz3pd22lq017ylf47hnha6y3vqcl3-tf-plugin-env.drv'...
created 88 symlinks in user environment
building '/nix/store/v1im7prhz6rm2zqbl483m71nq3szk9b9-terraform-0.10.8.drv'...
building '/nix/store/9vqpni583laspv0hqdzjqvlfclgh22xb-terraform-0.11.8.drv'...
/nix/store/9zay7wyq99698wp5db5j84blrxs77cjq-terraform-0.10.8
/nix/store/16h8nww6xxrxf39hzirblxb7cm5n65c9-terraform-0.11.8
```
