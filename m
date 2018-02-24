From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl: 2.9.5-1 -> 2.9.5-2
Date: Sat, 24 Feb 2018 07:05:31 +0000
Message-ID: <35448.c368206486@nixpkgs.nixlore.dev>
In-Reply-To: <35448@nixpkgs.nixlore.dev>
References: <35448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35448#issuecomment-368206486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35448&attempt_id=54c3ee01-8509-4ec5-bbe6-04a39540d67e)

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gqdg44dvxfwmc0j43j5a2maqc69vy0k7-testssl.sh-2.9.5-2
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gqdg44dvxfwmc0j43j5a2maqc69vy0k7-testssl.sh-2.9.5-2/bin 
patching script interpreter paths in /nix/store/gqdg44dvxfwmc0j43j5a2maqc69vy0k7-testssl.sh-2.9.5-2
/nix/store/gqdg44dvxfwmc0j43j5a2maqc69vy0k7-testssl.sh-2.9.5-2/bin/testssl.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-testssl.sh-2.9.5-2.drv-0 in /nix/store/gqdg44dvxfwmc0j43j5a2maqc69vy0k7-testssl.sh-2.9.5-2...
/nix/store/gqdg44dvxfwmc0j43j5a2maqc69vy0k7-testssl.sh-2.9.5-2
```
