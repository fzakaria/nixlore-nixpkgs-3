From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshift: 3.9.0 -> 3.10.0
Date: Sun, 05 Aug 2018 14:21:20 +0000
Message-ID: <44484.c410523424@nixpkgs.nixlore.dev>
In-Reply-To: <44484@nixpkgs.nixlore.dev>
References: <44484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44484#issuecomment-410523424
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44484&attempt_id=bff6b7c9-4ff4-4264-bbe2-28c0364514c1)

Attempted: openshift

Partial log (click to expand)
```
warning: GOPATH set to GOROOT (/nix/store/31ckssh08kn670431ldwsn14m7kr6phw-go-1.9.5/share/go) has no effect
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bg05j95xrd0213l07649l5pxc82ilv82-openshift-origin-3.10.0
shrinking /nix/store/bg05j95xrd0213l07649l5pxc82ilv82-openshift-origin-3.10.0/bin/oc
shrinking /nix/store/bg05j95xrd0213l07649l5pxc82ilv82-openshift-origin-3.10.0/bin/openshift
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bg05j95xrd0213l07649l5pxc82ilv82-openshift-origin-3.10.0/bin
patching script interpreter paths in /nix/store/bg05j95xrd0213l07649l5pxc82ilv82-openshift-origin-3.10.0
checking for references to /build in /nix/store/bg05j95xrd0213l07649l5pxc82ilv82-openshift-origin-3.10.0...
/nix/store/bg05j95xrd0213l07649l5pxc82ilv82-openshift-origin-3.10.0
```
