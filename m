From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guitarix: 0.36.1 -> 0.37.0
Date: Wed, 25 Apr 2018 23:31:06 +0000
Message-ID: <39494.c384465595@nixpkgs.nixlore.dev>
In-Reply-To: <39494@nixpkgs.nixlore.dev>
References: <39494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39494#issuecomment-384465595
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39494&attempt_id=c5c7bb1d-e67f-4d8b-bd7b-0ae8844ff3b8)

Attempted: guitarix

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/adgpmnc4449vwy62gii79sdfsc5zzd3d-glib-networking-2.56.0/lib  /nix/store/adgpmnc4449vwy62gii79sdfsc5zzd3d-glib-networking-2.56.0/libexec
patching script interpreter paths in /nix/store/adgpmnc4449vwy62gii79sdfsc5zzd3d-glib-networking-2.56.0
checking for references to /build in /nix/store/adgpmnc4449vwy62gii79sdfsc5zzd3d-glib-networking-2.56.0...
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
building of '/nix/store/7z1kx6f9q94aq3876p65hqq73xvvs2bs-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/dhvv09cbs47bw6k9kdwlxg4czk4736xs-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p14363m9a0jm6ay9dbjmf058hyk5pgsp-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/y0kcw89l6cjnx7whi2rak46vlp6ny1xc-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d6vvz49lk3m77jahc6ynq758kgzg3mks-guitarix-0.37.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/d6vvz49lk3m77jahc6ynq758kgzg3mks-guitarix-0.37.0.drv' failed
```
