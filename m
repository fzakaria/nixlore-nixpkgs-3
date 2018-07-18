From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: 1.2.1 -> 1.2.3
Date: Wed, 18 Jul 2018 23:11:32 +0000
Message-ID: <43777.c406102267@nixpkgs.nixlore.dev>
In-Reply-To: <43777@nixpkgs.nixlore.dev>
References: <43777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43777#issuecomment-406102267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43777&attempt_id=21bf447e-a2b9-44e8-ae32-6645b8aafcf5)

Attempted: fwup

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xg18fq2ay2asiwd6j2pncssfl5vg4x3f-fwup-1.2.3
shrinking /nix/store/xg18fq2ay2asiwd6j2pncssfl5vg4x3f-fwup-1.2.3/bin/fwup
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xg18fq2ay2asiwd6j2pncssfl5vg4x3f-fwup-1.2.3/bin
patching script interpreter paths in /nix/store/xg18fq2ay2asiwd6j2pncssfl5vg4x3f-fwup-1.2.3
/nix/store/xg18fq2ay2asiwd6j2pncssfl5vg4x3f-fwup-1.2.3/bin/img2fwup: interpreter directive changed from "/bin/bash" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/xg18fq2ay2asiwd6j2pncssfl5vg4x3f-fwup-1.2.3...
/nix/store/xg18fq2ay2asiwd6j2pncssfl5vg4x3f-fwup-1.2.3
```
