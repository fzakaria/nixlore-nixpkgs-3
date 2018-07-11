From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-landscape 0.1.17 -> 0.1.18
Date: Wed, 11 Jul 2018 19:30:56 +0000
Message-ID: <43380.c404284446@nixpkgs.nixlore.dev>
In-Reply-To: <43380@nixpkgs.nixlore.dev>
References: <43380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43380#issuecomment-404284446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43380&attempt_id=7f3547a7-26c1-4c3a-8b17-39f0bb9cccf1)

Attempted: terraform-landscape

Partial log (click to expand)
```
Successfully installed terraform_landscape-0.1.18
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gj1yijvhc1nranac9hav9fbdl5gjp75q-ruby2.4.4-terraform_landscape-0.1.18
patching script interpreter paths in /nix/store/gj1yijvhc1nranac9hav9fbdl5gjp75q-ruby2.4.4-terraform_landscape-0.1.18
/nix/store/gj1yijvhc1nranac9hav9fbdl5gjp75q-ruby2.4.4-terraform_landscape-0.1.18/lib/ruby/gems/2.4.0/gems/terraform_landscape-0.1.18/bin/landscape: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/f3svdpbdciz3c91nc8bj8qi0adc6p5zl-ruby-2.4.4/bin/ruby"
checking for references to /build in /nix/store/gj1yijvhc1nranac9hav9fbdl5gjp75q-ruby2.4.4-terraform_landscape-0.1.18...
building '/nix/store/kxzb2asl351bhmvk9cif0sxdz3zcyfri-terraform-landscape-0.1.18.drv'...
created 29 symlinks in user environment
/nix/store/drx3l4pvlwmcypc0snhm11v3d4pncb1c-terraform-landscape-0.1.18
```
