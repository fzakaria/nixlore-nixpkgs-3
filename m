From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Terraform 0.12.0-alpha2
Date: Tue, 20 Nov 2018 09:36:11 +0000
Message-ID: <50781.c440206045@nixpkgs.nixlore.dev>
In-Reply-To: <50781@nixpkgs.nixlore.dev>
References: <50781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50781#issuecomment-440206045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50781&attempt_id=72dae9a6-13aa-423c-8665-60e745b5b100)

Attempted: terraform, terraform_0_12, terragrunt

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/zpdcdbjjaj4bkag7rrjhcjbwmk7pv3fm-terraform-0.12.0-alpha2-bin
checking for references to /build in /nix/store/zpdcdbjjaj4bkag7rrjhcjbwmk7pv3fm-terraform-0.12.0-alpha2-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
copying path '/nix/store/1xv3yfzgggbaahml5z8wiqg8fi675142-terraform-provider-libvirt-0.4-bin' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/n60jhxbqwzx6zdgr92caljlszmlvxnda-tf-plugin-env' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/pf5xjai2jmafa2dpaxxryi87p9zrbmjw-terraform-0.11.10' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/2zzkbhwfv3d1qq41v6p8kp4rdqvdij96-terragrunt-0.17.2-bin' from 'https://nix-cache.s3.amazonaws.com'...
/nix/store/l0zsjrhfq3p43crh71pcz2hzn47y8gmx-terraform-0.11.10-bin
/nix/store/zpdcdbjjaj4bkag7rrjhcjbwmk7pv3fm-terraform-0.12.0-alpha2-bin
/nix/store/2zzkbhwfv3d1qq41v6p8kp4rdqvdij96-terragrunt-0.17.2-bin
```
