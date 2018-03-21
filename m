From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netsurf.buildsystem: 1.5 -> 1.6
Date: Wed, 21 Mar 2018 02:52:44 +0000
Message-ID: <37520.c374820908@nixpkgs.nixlore.dev>
In-Reply-To: <37520@nixpkgs.nixlore.dev>
References: <37520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37520#issuecomment-374820908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37520&attempt_id=30931ac2-fc10-4403-85e1-034c4a7169b9)

Attempted: netsurf.buildsystem

Partial log (click to expand)
```
for C in jenkins-build.sh; do \
        cp citools/$C /nix/store/hav5vshrpnr8kzp61s0h3qfw7ac9l70y-netsurf-buildsystem-1.6/share/netsurf-buildsystem/citools/; \
done
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hav5vshrpnr8kzp61s0h3qfw7ac9l70y-netsurf-buildsystem-1.6
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/hav5vshrpnr8kzp61s0h3qfw7ac9l70y-netsurf-buildsystem-1.6
/nix/store/hav5vshrpnr8kzp61s0h3qfw7ac9l70y-netsurf-buildsystem-1.6/share/netsurf-buildsystem/citools/jenkins-build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/hav5vshrpnr8kzp61s0h3qfw7ac9l70y-netsurf-buildsystem-1.6...
/nix/store/hav5vshrpnr8kzp61s0h3qfw7ac9l70y-netsurf-buildsystem-1.6
```
