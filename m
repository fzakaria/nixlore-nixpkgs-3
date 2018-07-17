From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hub: 2.4.0 -> 2.5.0
Date: Tue, 17 Jul 2018 12:45:46 +0000
Message-ID: <43617.c405569091@nixpkgs.nixlore.dev>
In-Reply-To: <43617@nixpkgs.nixlore.dev>
References: <43617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43617#issuecomment-405569091
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43617&attempt_id=50e59ad3-6443-48b0-bbab-35bb84547346)

Attempted: gitAndTools.hub

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x5dr2j4lx9f3w40mjm732li520ixafxc-hub-2.5.0-bin
shrinking /nix/store/x5dr2j4lx9f3w40mjm732li520ixafxc-hub-2.5.0-bin/bin/hub
gzipping man pages under /nix/store/x5dr2j4lx9f3w40mjm732li520ixafxc-hub-2.5.0-bin/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x5dr2j4lx9f3w40mjm732li520ixafxc-hub-2.5.0-bin/bin
patching script interpreter paths in /nix/store/x5dr2j4lx9f3w40mjm732li520ixafxc-hub-2.5.0-bin
checking for references to /build in /nix/store/x5dr2j4lx9f3w40mjm732li520ixafxc-hub-2.5.0-bin...
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
/nix/store/x5dr2j4lx9f3w40mjm732li520ixafxc-hub-2.5.0-bin
```
