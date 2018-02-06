From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: add the version component to terraform provider paths
Date: Tue, 06 Feb 2018 19:17:27 +0000
Message-ID: <34497.c363533719@nixpkgs.nixlore.dev>
In-Reply-To: <34497@nixpkgs.nixlore.dev>
References: <34497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34497#issuecomment-363533719
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34497&attempt_id=bec73ade-4ec7-486f-b3f1-eb7a1f9c6d39)

Partial log (click to expand)
```
/nix/store/xf987pqr85b49mgwdz3bd7z49szzhk96-terraform-provider-azurerm-1.0.0/share/go/src/github.com/terraform-providers/terraform-provider-azurerm/vendor/github.com/golang/protobuf/ptypes/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash -e"
/nix/store/xf987pqr85b49mgwdz3bd7z49szzhk96-terraform-provider-azurerm-1.0.0/share/go/src/github.com/terraform-providers/terraform-provider-azurerm/vendor/github.com/posener/complete/test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
/nix/store/xf987pqr85b49mgwdz3bd7z49szzhk96-terraform-provider-azurerm-1.0.0/share/go/src/github.com/terraform-providers/terraform-provider-azurerm/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
/nix/store/xf987pqr85b49mgwdz3bd7z49szzhk96-terraform-provider-azurerm-1.0.0/share/go/src/github.com/terraform-providers/terraform-provider-azurerm/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
/nix/store/xf987pqr85b49mgwdz3bd7z49szzhk96-terraform-provider-azurerm-1.0.0/share/go/src/github.com/terraform-providers/terraform-provider-azurerm/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
/nix/store/xf987pqr85b49mgwdz3bd7z49szzhk96-terraform-provider-azurerm-1.0.0/share/go/src/github.com/terraform-providers/terraform-provider-azurerm/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/xf987pqr85b49mgwdz3bd7z49szzhk96-terraform-provider-azurerm-1.0.0...
cannot build derivation '/nix/store/hd1yj1l7pa82v53ryf2ahp2km5iqpps0-tf-plugin-env.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/w1xqbckws4bwn2cilwyp0b71445idcl1-terraform-0.11.3-with-plugins.drv': 1 dependencies couldn't be built
error: build of '/nix/store/w1xqbckws4bwn2cilwyp0b71445idcl1-terraform-0.11.3-with-plugins.drv' failed
```
