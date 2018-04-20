From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eff: 20140928 -> 5.0
Date: Fri, 20 Apr 2018 16:11:27 +0000
Message-ID: <39264.c383145756@nixpkgs.nixlore.dev>
In-Reply-To: <39264@nixpkgs.nixlore.dev>
References: <39264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39264#issuecomment-383145756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39264&attempt_id=5b3e8f83-9c1d-49a6-a839-8a20cb4edb93)

Attempted: eff

Partial log (click to expand)
```
install flags: install SHELL=/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash
ocaml setup.ml -install
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d5pskx2s9gac39kn31n1jj04fc82gvg3-eff-5.0
shrinking /nix/store/d5pskx2s9gac39kn31n1jj04fc82gvg3-eff-5.0/bin/eff
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d5pskx2s9gac39kn31n1jj04fc82gvg3-eff-5.0/bin
patching script interpreter paths in /nix/store/d5pskx2s9gac39kn31n1jj04fc82gvg3-eff-5.0
checking for references to /build in /nix/store/d5pskx2s9gac39kn31n1jj04fc82gvg3-eff-5.0...
/nix/store/d5pskx2s9gac39kn31n1jj04fc82gvg3-eff-5.0
```
