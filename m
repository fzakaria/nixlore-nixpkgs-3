From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pspg: 1.1.0 -> 1.1.1
Date: Mon, 07 May 2018 06:03:23 +0000
Message-ID: <40070.c386965736@nixpkgs.nixlore.dev>
In-Reply-To: <40070@nixpkgs.nixlore.dev>
References: <40070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40070#issuecomment-386965736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40070&attempt_id=8630d684-88f9-4ede-a81d-a9e102928a6a)

Attempted: pspg

Partial log (click to expand)
```
install flags: install SHELL=/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash PREFIX=/nix/store/xcmwadgzcvvw3zbfmd6wrmaiq2dl4f9n-pspg-1.1.1 PKG_CONFIG=/nix/store/jr9zv34992hnjngf3xjq1k8cjpvm72qs-pkg-config-0.29.2/bin/pkg-config
tools/install.sh bin pspg "/nix/store/xcmwadgzcvvw3zbfmd6wrmaiq2dl4f9n-pspg-1.1.1/bin"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xcmwadgzcvvw3zbfmd6wrmaiq2dl4f9n-pspg-1.1.1
shrinking /nix/store/xcmwadgzcvvw3zbfmd6wrmaiq2dl4f9n-pspg-1.1.1/bin/pspg
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xcmwadgzcvvw3zbfmd6wrmaiq2dl4f9n-pspg-1.1.1/bin
patching script interpreter paths in /nix/store/xcmwadgzcvvw3zbfmd6wrmaiq2dl4f9n-pspg-1.1.1
checking for references to /build in /nix/store/xcmwadgzcvvw3zbfmd6wrmaiq2dl4f9n-pspg-1.1.1...
/nix/store/xcmwadgzcvvw3zbfmd6wrmaiq2dl4f9n-pspg-1.1.1
```
