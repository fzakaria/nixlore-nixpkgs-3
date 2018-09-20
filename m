From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pspg: 1.4.2 -> 1.6.2
Date: Thu, 20 Sep 2018 13:28:31 +0000
Message-ID: <46973.c423182995@nixpkgs.nixlore.dev>
In-Reply-To: <46973@nixpkgs.nixlore.dev>
References: <46973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46973#issuecomment-423182995
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46973&attempt_id=a3192a6a-bd7a-4d61-8716-00d64b34d323)

Attempted: pspg

Partial log (click to expand)
```
install flags: SHELL=/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash PREFIX=/nix/store/8snh6wwicbgmvzd91ix3iqbl7l7h0rhr-pspg-1.6.2 PKG_CONFIG=/nix/store/58cqd02bw9n2mwbp0zbyki8vsb5vm1r1-pkg-config-0.29.2/bin/pkg-config install
tools/install.sh bin pspg "/nix/store/8snh6wwicbgmvzd91ix3iqbl7l7h0rhr-pspg-1.6.2/bin"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8snh6wwicbgmvzd91ix3iqbl7l7h0rhr-pspg-1.6.2
shrinking /nix/store/8snh6wwicbgmvzd91ix3iqbl7l7h0rhr-pspg-1.6.2/bin/pspg
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8snh6wwicbgmvzd91ix3iqbl7l7h0rhr-pspg-1.6.2/bin
patching script interpreter paths in /nix/store/8snh6wwicbgmvzd91ix3iqbl7l7h0rhr-pspg-1.6.2
checking for references to /build in /nix/store/8snh6wwicbgmvzd91ix3iqbl7l7h0rhr-pspg-1.6.2...
/nix/store/8snh6wwicbgmvzd91ix3iqbl7l7h0rhr-pspg-1.6.2
```
