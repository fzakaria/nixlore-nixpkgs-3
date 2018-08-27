From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: use system lcms2 on aarch64
Date: Mon, 27 Aug 2018 20:27:09 +0000
Message-ID: <45682.c416357224@nixpkgs.nixlore.dev>
In-Reply-To: <45682@nixpkgs.nixlore.dev>
References: <45682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45682#issuecomment-416357224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45682&attempt_id=a8232792-703b-4102-97ac-a3e6a9a1246b)

Attempted: opencolorio

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/g0vdxz3c1c7vca5ad7kyn5drmiv81c4i-opencolorio-1.1.0/lib
patching script interpreter paths in /nix/store/g0vdxz3c1c7vca5ad7kyn5drmiv81c4i-opencolorio-1.1.0
/nix/store/g0vdxz3c1c7vca5ad7kyn5drmiv81c4i-opencolorio-1.1.0/share/ocio/setup_ocio.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/g0vdxz3c1c7vca5ad7kyn5drmiv81c4i-opencolorio-1.1.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/284rczh75mh30nfyx12sg47j9n69rggr-opencolorio-1.1.0-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/284rczh75mh30nfyx12sg47j9n69rggr-opencolorio-1.1.0-dev/lib
patching script interpreter paths in /nix/store/284rczh75mh30nfyx12sg47j9n69rggr-opencolorio-1.1.0-dev
checking for references to /build in /nix/store/284rczh75mh30nfyx12sg47j9n69rggr-opencolorio-1.1.0-dev...
/nix/store/xwchj7740wzwa6nxkyzv47zfwi330wdp-opencolorio-1.1.0-bin
```
