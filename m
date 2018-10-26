From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 1.0.8 -> 1.0.9
Date: Fri, 26 Oct 2018 23:12:48 +0000
Message-ID: <49142.c433566694@nixpkgs.nixlore.dev>
In-Reply-To: <49142@nixpkgs.nixlore.dev>
References: <49142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49142#issuecomment-433566694
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49142&attempt_id=b58bbf98-6ff2-4fab-88c3-8619c9a4ab34)

Attempted: kustomize

Partial log (click to expand)
```
sigs.k8s.io/kustomize
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5i11hmjs5l5yp6zbnmkl9r3gf68c3fa3-kustomize-1.0.9-bin
shrinking /nix/store/5i11hmjs5l5yp6zbnmkl9r3gf68c3fa3-kustomize-1.0.9-bin/bin/kustomize
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5i11hmjs5l5yp6zbnmkl9r3gf68c3fa3-kustomize-1.0.9-bin/bin
patching script interpreter paths in /nix/store/5i11hmjs5l5yp6zbnmkl9r3gf68c3fa3-kustomize-1.0.9-bin
checking for references to /build in /nix/store/5i11hmjs5l5yp6zbnmkl9r3gf68c3fa3-kustomize-1.0.9-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
```
