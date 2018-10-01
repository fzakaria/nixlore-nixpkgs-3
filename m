From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-landscape: 0.2.0 -> 0.2.1
Date: Mon, 01 Oct 2018 21:43:08 +0000
Message-ID: <47611.c426073308@nixpkgs.nixlore.dev>
In-Reply-To: <47611@nixpkgs.nixlore.dev>
References: <47611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47611#issuecomment-426073308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47611&attempt_id=ac6dcd6e-e06d-466e-a530-ea3cfd0644fb)

Attempted: terraform-landscape

Partial log (click to expand)
```
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6fsmwyjp7m4ycgm4x66jhj3643sxji6c-ruby2.5.1-terraform_landscape-0.2.1
patching script interpreter paths in /nix/store/6fsmwyjp7m4ycgm4x66jhj3643sxji6c-ruby2.5.1-terraform_landscape-0.2.1
/nix/store/6fsmwyjp7m4ycgm4x66jhj3643sxji6c-ruby2.5.1-terraform_landscape-0.2.1/lib/ruby/gems/2.5.0/gems/terraform_landscape-0.2.1/bin/landscape: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/42lf7caji1bykgrzmf22a58sqyb9knjj-ruby-2.5.1/bin/ruby"
checking for references to /build in /nix/store/6fsmwyjp7m4ycgm4x66jhj3643sxji6c-ruby2.5.1-terraform_landscape-0.2.1...
building '/nix/store/rj2fj6dmrxbi1pbn1f3pgd1vq3wnlfl3-terraform_landscape-0.2.1.drv'...
created 29 symlinks in user environment
building '/nix/store/x24x23sphz36l3nbv16r7bxqv31jc1ih-terraform_landscape-0.2.1.drv'...
/nix/store/nl7bw9k3gc9jig8q9qf8pc5b405caslx-terraform_landscape-0.2.1
```
