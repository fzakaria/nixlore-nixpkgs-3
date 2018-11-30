From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gandi-cli: 0.19 -> 1.3
Date: Fri, 30 Nov 2018 21:28:46 +0000
Message-ID: <51284.c443345147@nixpkgs.nixlore.dev>
In-Reply-To: <51284@nixpkgs.nixlore.dev>
References: <51284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51284#issuecomment-443345147
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51284&attempt_id=932c7143-0edb-4f3a-896e-247fccf57549)

Attempted: gandi-cli

Partial log (click to expand)
```
Successfully installed gandi.cli-1.3
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q2kckq5n3rzm1i2d2m3i0jb19ypj2y4q-gandi-cli-1.3
strip is /nix/store/bbla06nbjnpi55x9b3zm945vq1mf5fbh-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q2kckq5n3rzm1i2d2m3i0jb19ypj2y4q-gandi-cli-1.3/lib  /nix/store/q2kckq5n3rzm1i2d2m3i0jb19ypj2y4q-gandi-cli-1.3/bin
patching script interpreter paths in /nix/store/q2kckq5n3rzm1i2d2m3i0jb19ypj2y4q-gandi-cli-1.3
checking for references to /build/ in /nix/store/q2kckq5n3rzm1i2d2m3i0jb19ypj2y4q-gandi-cli-1.3...
wrapping `/nix/store/q2kckq5n3rzm1i2d2m3i0jb19ypj2y4q-gandi-cli-1.3/bin/gandi'...
/nix/store/q2kckq5n3rzm1i2d2m3i0jb19ypj2y4q-gandi-cli-1.3
```
