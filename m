From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 1.0.4 -> 1.0.8
Date: Fri, 28 Sep 2018 17:56:03 +0000
Message-ID: <47489.c425516849@nixpkgs.nixlore.dev>
In-Reply-To: <47489@nixpkgs.nixlore.dev>
References: <47489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47489#issuecomment-425516849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47489&attempt_id=17c3bbac-2c9a-4a6b-8f95-f3a4786a0dfd)

Attempted: kustomize

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gx4d6jjyiwknwbasbwwssm4jk8ibl86c-kustomize-1.0.8-bin
shrinking /nix/store/gx4d6jjyiwknwbasbwwssm4jk8ibl86c-kustomize-1.0.8-bin/bin/kustomize
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gx4d6jjyiwknwbasbwwssm4jk8ibl86c-kustomize-1.0.8-bin/bin
patching script interpreter paths in /nix/store/gx4d6jjyiwknwbasbwwssm4jk8ibl86c-kustomize-1.0.8-bin
checking for references to /build in /nix/store/gx4d6jjyiwknwbasbwwssm4jk8ibl86c-kustomize-1.0.8-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/gx4d6jjyiwknwbasbwwssm4jk8ibl86c-kustomize-1.0.8-bin
```
