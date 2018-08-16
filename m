From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pspg: 1.2.1 -> 1.3.0
Date: Thu, 16 Aug 2018 22:05:14 +0000
Message-ID: <45160.c413698819@nixpkgs.nixlore.dev>
In-Reply-To: <45160@nixpkgs.nixlore.dev>
References: <45160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45160#issuecomment-413698819
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45160&attempt_id=59531b88-11a1-493d-9526-07ec2bbfc983)

Attempted: pspg

Partial log (click to expand)
```
install flags: SHELL=/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash PREFIX=/nix/store/cc6whww1mfifv67hhypnj8ncnyb0fx22-pspg-1.3.0 PKG_CONFIG=/nix/store/091bir0r4wdbq898i8v6z33297mx69k1-pkg-config-0.29.2/bin/pkg-config install
tools/install.sh bin pspg "/nix/store/cc6whww1mfifv67hhypnj8ncnyb0fx22-pspg-1.3.0/bin"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cc6whww1mfifv67hhypnj8ncnyb0fx22-pspg-1.3.0
shrinking /nix/store/cc6whww1mfifv67hhypnj8ncnyb0fx22-pspg-1.3.0/bin/pspg
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cc6whww1mfifv67hhypnj8ncnyb0fx22-pspg-1.3.0/bin
patching script interpreter paths in /nix/store/cc6whww1mfifv67hhypnj8ncnyb0fx22-pspg-1.3.0
checking for references to /build in /nix/store/cc6whww1mfifv67hhypnj8ncnyb0fx22-pspg-1.3.0...
/nix/store/cc6whww1mfifv67hhypnj8ncnyb0fx22-pspg-1.3.0
```
