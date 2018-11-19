From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Terraform 0.12.0-alpha2
Date: Mon, 19 Nov 2018 20:46:44 +0000
Message-ID: <50781.c440036145@nixpkgs.nixlore.dev>
In-Reply-To: <50781@nixpkgs.nixlore.dev>
References: <50781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50781#issuecomment-440036145
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50781&attempt_id=a1cf16b1-2e3a-4de2-b9f4-6fbaaeb3609d)

Attempted: terraform, terraform_0_12

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zpdcdbjjaj4bkag7rrjhcjbwmk7pv3fm-terraform-0.12.0-alpha2-bin
shrinking /nix/store/zpdcdbjjaj4bkag7rrjhcjbwmk7pv3fm-terraform-0.12.0-alpha2-bin/bin/terraform
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zpdcdbjjaj4bkag7rrjhcjbwmk7pv3fm-terraform-0.12.0-alpha2-bin/bin
patching script interpreter paths in /nix/store/zpdcdbjjaj4bkag7rrjhcjbwmk7pv3fm-terraform-0.12.0-alpha2-bin
checking for references to /build in /nix/store/zpdcdbjjaj4bkag7rrjhcjbwmk7pv3fm-terraform-0.12.0-alpha2-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/l0zsjrhfq3p43crh71pcz2hzn47y8gmx-terraform-0.11.10-bin
/nix/store/zpdcdbjjaj4bkag7rrjhcjbwmk7pv3fm-terraform-0.12.0-alpha2-bin
```
