From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pspg: 1.0.0 -> 1.1.0
Date: Fri, 27 Apr 2018 08:05:49 +0000
Message-ID: <39568.c384897324@nixpkgs.nixlore.dev>
In-Reply-To: <39568@nixpkgs.nixlore.dev>
References: <39568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39568#issuecomment-384897324
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39568&attempt_id=e006faff-7ac7-4df5-b61c-1eb303ff1874)

Attempted: pspg

Partial log (click to expand)
```
install flags: install SHELL=/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash PREFIX=/nix/store/4djzxfiwlqb5fn8w0239rx9vfl6hp035-pspg-1.1.0 PKG_CONFIG=/nix/store/ms8zi9sndgcgvmm07j6v2cknjh8x249j-pkg-config-0.29.2/bin/pkg-config
tools/install.sh bin pspg "/nix/store/4djzxfiwlqb5fn8w0239rx9vfl6hp035-pspg-1.1.0/bin"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4djzxfiwlqb5fn8w0239rx9vfl6hp035-pspg-1.1.0
shrinking /nix/store/4djzxfiwlqb5fn8w0239rx9vfl6hp035-pspg-1.1.0/bin/pspg
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4djzxfiwlqb5fn8w0239rx9vfl6hp035-pspg-1.1.0/bin
patching script interpreter paths in /nix/store/4djzxfiwlqb5fn8w0239rx9vfl6hp035-pspg-1.1.0
checking for references to /build in /nix/store/4djzxfiwlqb5fn8w0239rx9vfl6hp035-pspg-1.1.0...
/nix/store/4djzxfiwlqb5fn8w0239rx9vfl6hp035-pspg-1.1.0
```
