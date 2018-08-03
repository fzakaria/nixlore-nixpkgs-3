From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform: update providers
Date: Fri, 03 Aug 2018 23:30:23 +0000
Message-ID: <44430.c410401119@nixpkgs.nixlore.dev>
In-Reply-To: <44430@nixpkgs.nixlore.dev>
References: <44430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44430#issuecomment-410401119
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44430&attempt_id=6fd51765-5467-4ee2-9979-a0ed086d5d7e)

Attempted: terraform_0_10-full, terraform-full, terragrunt, terraform-provider-libvirt

Partial log (click to expand)
```
shrinking /nix/store/g590jhh6h5q41vzgcdjymlq4dv0d63bi-terragrunt-0.14.6-bin/bin/.terragrunt-wrapped
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g590jhh6h5q41vzgcdjymlq4dv0d63bi-terragrunt-0.14.6-bin/bin
patching script interpreter paths in /nix/store/g590jhh6h5q41vzgcdjymlq4dv0d63bi-terragrunt-0.14.6-bin
checking for references to /build in /nix/store/g590jhh6h5q41vzgcdjymlq4dv0d63bi-terragrunt-0.14.6-bin...
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
/nix/store/nj35gip62xhsynnx2hncgmly19zbyc69-terraform-0.10.8
/nix/store/hakdxkm8y97mqhhkavgfica62a2wmlzg-terraform-0.11.7
/nix/store/g590jhh6h5q41vzgcdjymlq4dv0d63bi-terragrunt-0.14.6-bin
/nix/store/qws9wclvm5vr23wz04lj7pxxzq9ppymq-terraform-provider-libvirt-0.4-bin
```
