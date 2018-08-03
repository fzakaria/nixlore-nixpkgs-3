From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform: update providers
Date: Fri, 03 Aug 2018 23:15:04 +0000
Message-ID: <44430.c410398966@nixpkgs.nixlore.dev>
In-Reply-To: <44430@nixpkgs.nixlore.dev>
References: <44430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44430#issuecomment-410398966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44430&attempt_id=b07b7d0f-4c77-4835-961e-4853b84c7f82)

Attempted: terraform, terraform-provider-libvirt

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fsr9w3l9dcmfns5j97cd6wszh4mm07cq-terraform-provider-libvirt-0.4-bin
shrinking /nix/store/fsr9w3l9dcmfns5j97cd6wszh4mm07cq-terraform-provider-libvirt-0.4-bin/bin/terraform-provider-libvirt
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fsr9w3l9dcmfns5j97cd6wszh4mm07cq-terraform-provider-libvirt-0.4-bin/bin
patching script interpreter paths in /nix/store/fsr9w3l9dcmfns5j97cd6wszh4mm07cq-terraform-provider-libvirt-0.4-bin
checking for references to /build in /nix/store/fsr9w3l9dcmfns5j97cd6wszh4mm07cq-terraform-provider-libvirt-0.4-bin...
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
/nix/store/rwxz82n1b2jvqyv1x827kpzrxiw4fk75-terraform-0.11.7-bin
/nix/store/fsr9w3l9dcmfns5j97cd6wszh4mm07cq-terraform-provider-libvirt-0.4-bin
```
