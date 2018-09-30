From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-gandi: init at 0.0.1
Date: Sun, 30 Sep 2018 17:58:55 +0000
Message-ID: <47246.c425739014@nixpkgs.nixlore.dev>
In-Reply-To: <47246@nixpkgs.nixlore.dev>
References: <47246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47246#issuecomment-425739014
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47246&attempt_id=ff00a4e8-3715-4249-a3eb-6ca598c9132c)

Attempted: terraform-provider-gandi

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/aas0193zhj6j417b4m9rd83ss3lk5p2c-terraform-provider-gandi-0.0.1-bin
shrinking /nix/store/aas0193zhj6j417b4m9rd83ss3lk5p2c-terraform-provider-gandi-0.0.1-bin/bin/terraform-provider-gandi_v0.0.1
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aas0193zhj6j417b4m9rd83ss3lk5p2c-terraform-provider-gandi-0.0.1-bin/bin
patching script interpreter paths in /nix/store/aas0193zhj6j417b4m9rd83ss3lk5p2c-terraform-provider-gandi-0.0.1-bin
/nix/store/aas0193zhj6j417b4m9rd83ss3lk5p2c-terraform-provider-gandi-0.0.1-bin
checking for references to /build in /nix/store/aas0193zhj6j417b4m9rd83ss3lk5p2c-terraform-provider-gandi-0.0.1-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
```
