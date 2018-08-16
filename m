From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform_0_11: 0.11.7 -> 0.11.8
Date: Thu, 16 Aug 2018 19:26:42 +0000
Message-ID: <45117.c413657857@nixpkgs.nixlore.dev>
In-Reply-To: <45117@nixpkgs.nixlore.dev>
References: <45117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45117#issuecomment-413657857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45117&attempt_id=496fbfd5-47cf-49cd-a6b6-cc1c009ca1d0)

Attempted: terraform_0_11

Partial log (click to expand)
```
github.com/hashicorp/terraform/tools/terraform-bundle
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7b0lykfjb7p7zqv5mnl7hb4aw6b4nh8q-terraform-0.11.8-bin
shrinking /nix/store/7b0lykfjb7p7zqv5mnl7hb4aw6b4nh8q-terraform-0.11.8-bin/bin/terraform
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7b0lykfjb7p7zqv5mnl7hb4aw6b4nh8q-terraform-0.11.8-bin/bin
patching script interpreter paths in /nix/store/7b0lykfjb7p7zqv5mnl7hb4aw6b4nh8q-terraform-0.11.8-bin
checking for references to /build in /nix/store/7b0lykfjb7p7zqv5mnl7hb4aw6b4nh8q-terraform-0.11.8-bin...
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
```
