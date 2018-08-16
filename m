From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pulseeffects, lightdm-gtk-greeter, gxmessage, viking: depend on hicolor-icon-theme
Date: Thu, 16 Aug 2018 00:59:04 +0000
Message-ID: <43633.c413387719@nixpkgs.nixlore.dev>
In-Reply-To: <43633@nixpkgs.nixlore.dev>
References: <43633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43633#issuecomment-413387719
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43633&attempt_id=f4f617f3-8923-4979-8e3b-0e3d74fe1579)

Attempted: pulseeffects, gxmessage, viking

The following builds were skipped because they don't evaluate on x86_64-linux: lightdm-gtk-greeter

Partial log (click to expand)
```
make[1]: Leaving directory '/build/viking-1.6.2'
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5gnbnp15acpx81nldkhpb9avjmv4fwpn-viking-1.6.2
shrinking /nix/store/5gnbnp15acpx81nldkhpb9avjmv4fwpn-viking-1.6.2/bin/.viking-wrapped
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5gnbnp15acpx81nldkhpb9avjmv4fwpn-viking-1.6.2/bin
patching script interpreter paths in /nix/store/5gnbnp15acpx81nldkhpb9avjmv4fwpn-viking-1.6.2
checking for references to /build in /nix/store/5gnbnp15acpx81nldkhpb9avjmv4fwpn-viking-1.6.2...
```
