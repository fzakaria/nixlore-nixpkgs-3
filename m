From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pspg: 1.1.1 -> 1.2.1
Date: Sat, 21 Jul 2018 19:52:18 +0000
Message-ID: <43916.c406819795@nixpkgs.nixlore.dev>
In-Reply-To: <43916@nixpkgs.nixlore.dev>
References: <43916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43916#issuecomment-406819795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43916&attempt_id=c6b98b50-61a5-4928-a3cb-2330bb9c58a1)

Attempted: pspg

Partial log (click to expand)
```
install flags: SHELL=/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/bash PREFIX=/nix/store/h69ykxk06yiia8j27fg9fnapx0cdrfhv-pspg-1.2.1 PKG_CONFIG=/nix/store/y01ly54bc7i730xxgcjdsrrysavg9igm-pkg-config-0.29.2/bin/pkg-config install
tools/install.sh bin pspg "/nix/store/h69ykxk06yiia8j27fg9fnapx0cdrfhv-pspg-1.2.1/bin"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h69ykxk06yiia8j27fg9fnapx0cdrfhv-pspg-1.2.1
shrinking /nix/store/h69ykxk06yiia8j27fg9fnapx0cdrfhv-pspg-1.2.1/bin/pspg
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h69ykxk06yiia8j27fg9fnapx0cdrfhv-pspg-1.2.1/bin
patching script interpreter paths in /nix/store/h69ykxk06yiia8j27fg9fnapx0cdrfhv-pspg-1.2.1
checking for references to /build in /nix/store/h69ykxk06yiia8j27fg9fnapx0cdrfhv-pspg-1.2.1...
/nix/store/h69ykxk06yiia8j27fg9fnapx0cdrfhv-pspg-1.2.1
```
