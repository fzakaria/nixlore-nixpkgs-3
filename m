From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform: update all providers and move nixos provider under terraform.withPlugins
Date: Wed, 19 Sep 2018 02:31:52 +0000
Message-ID: <46864.c422627294@nixpkgs.nixlore.dev>
In-Reply-To: <46864@nixpkgs.nixlore.dev>
References: <46864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46864#issuecomment-422627294
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46864&attempt_id=34110fe2-1e01-4950-bb7f-0735bafbafdb)

Attempted: terraform_0_10-full, terraform_0_11-full

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/c469c5w4svbh812vww14sfdif3kpy76d-terraform-provider-oci-3.0.0-bin/bin
patching script interpreter paths in /nix/store/c469c5w4svbh812vww14sfdif3kpy76d-terraform-provider-oci-3.0.0-bin
checking for references to /build in /nix/store/c469c5w4svbh812vww14sfdif3kpy76d-terraform-provider-oci-3.0.0-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
building '/nix/store/b8czz3pd22lq017ylf47hnha6y3vqcl3-tf-plugin-env.drv'...
created 88 symlinks in user environment
building '/nix/store/v1im7prhz6rm2zqbl483m71nq3szk9b9-terraform-0.10.8.drv'...
building '/nix/store/9vqpni583laspv0hqdzjqvlfclgh22xb-terraform-0.11.8.drv'...
/nix/store/9zay7wyq99698wp5db5j84blrxs77cjq-terraform-0.10.8
/nix/store/16h8nww6xxrxf39hzirblxb7cm5n65c9-terraform-0.11.8
```
