From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform: update all providers and move nixos provider under terraform.withPlugins
Date: Tue, 18 Sep 2018 21:21:41 +0000
Message-ID: <46864.c422560088@nixpkgs.nixlore.dev>
In-Reply-To: <46864@nixpkgs.nixlore.dev>
References: <46864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46864#issuecomment-422560088
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46864&attempt_id=85c69565-00cb-46d6-a0b2-fd3d8558afdd)

Attempted: terraform_0_10-full, terraform_0_11-full

Partial log (click to expand)
```
shrinking /nix/store/sk5dmgb1vchm6qvzlr34l5lifsz7c1vn-terraform-provider-vsphere-1.8.1-bin/bin/terraform-provider-vsphere_v1.8.1
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sk5dmgb1vchm6qvzlr34l5lifsz7c1vn-terraform-provider-vsphere-1.8.1-bin/bin
patching script interpreter paths in /nix/store/sk5dmgb1vchm6qvzlr34l5lifsz7c1vn-terraform-provider-vsphere-1.8.1-bin
checking for references to /build in /nix/store/sk5dmgb1vchm6qvzlr34l5lifsz7c1vn-terraform-provider-vsphere-1.8.1-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
cannot build derivation '/nix/store/01ca6pwz60hvrdff8nxx2yaysm4kcqk6-tf-plugin-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/55rsabxvfgg5w1ppx5psq15kds3dlp8z-terraform-0.10.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/116iiihg094ij3anxzpf091nkwl1ls15-terraform-0.11.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/116iiihg094ij3anxzpf091nkwl1ls15-terraform-0.11.8.drv', '/nix/store/55rsabxvfgg5w1ppx5psq15kds3dlp8z-terraform-0.10.8.drv' failed
```
