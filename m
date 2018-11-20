From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Terraform 0.12.0-alpha2
Date: Tue, 20 Nov 2018 09:42:26 +0000
Message-ID: <50781.c440208211@nixpkgs.nixlore.dev>
In-Reply-To: <50781@nixpkgs.nixlore.dev>
References: <50781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50781#issuecomment-440208211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50781&attempt_id=f9773064-85a0-4ee8-abf9-fbbd4514f761)

Attempted: terraform, terraform_0_12, terragrunt

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rfpkkzxnb9bqmcv3yjs8p1qvdc83gh8q-terragrunt-0.17.2-bin
shrinking /nix/store/rfpkkzxnb9bqmcv3yjs8p1qvdc83gh8q-terragrunt-0.17.2-bin/bin/.terragrunt-wrapped
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rfpkkzxnb9bqmcv3yjs8p1qvdc83gh8q-terragrunt-0.17.2-bin/bin
patching script interpreter paths in /nix/store/rfpkkzxnb9bqmcv3yjs8p1qvdc83gh8q-terragrunt-0.17.2-bin
checking for references to /build in /nix/store/rfpkkzxnb9bqmcv3yjs8p1qvdc83gh8q-terragrunt-0.17.2-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
error: build of '/nix/store/ih3f17hlgyflh05gp5nzqpj1zzzzd2sj-terraform-0.12.0-alpha2.drv' failed
```
