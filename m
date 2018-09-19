From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform: update all providers and move nixos provider under terraform.withPlugins
Date: Wed, 19 Sep 2018 03:40:36 +0000
Message-ID: <46864.c422640019@nixpkgs.nixlore.dev>
In-Reply-To: <46864@nixpkgs.nixlore.dev>
References: <46864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46864#issuecomment-422640019
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46864&attempt_id=bb91325e-290a-42b1-9ffa-bd20d3bb1ffb)

Attempted: terraform_0_10-full, terraform_0_11-full

Partial log (click to expand)
```
        /build/go/src/github.com/IBM-Cloud/terraform-provider-ibm/vendor/github.com/terraform-providers/terraform-provider-ibm/version (vendor tree)
        /nix/store/dpn7f7321la6djc2ccv0i97qn2k1nngj-go-1.11/share/go/src/github.com/terraform-providers/terraform-provider-ibm/version (from $GOROOT)
        /build/go/src/github.com/terraform-providers/terraform-provider-ibm/version (from $GOPATH)
github.com/IBM-Cloud/terraform-provider-ibm/vendor/github.com/hashicorp/go-version
github.com/IBM-Cloud/terraform-provider-ibm/version
builder for '/nix/store/xpqxk9dpq7qylsyajgrkmff2wgn5xqvl-terraform-provider-ibm-0.11.3.drv' failed with exit code 2
cannot build derivation '/nix/store/hibani391ag8bc7baz46051iriad1kz8-tf-plugin-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q3mfk6c693hbfx7l5mkx4rbrp2x6lkb5-terraform-0.10.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ldwfpwfc552p81l25iyrpck3a3g2fpj3-terraform-0.11.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ldwfpwfc552p81l25iyrpck3a3g2fpj3-terraform-0.11.8.drv', '/nix/store/q3mfk6c693hbfx7l5mkx4rbrp2x6lkb5-terraform-0.10.8.drv' failed
```
