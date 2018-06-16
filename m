From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherape: 0.9.17 -> 0.9.18
Date: Sat, 16 Jun 2018 12:18:41 +0000
Message-ID: <42068.c397808526@nixpkgs.nixlore.dev>
In-Reply-To: <42068@nixpkgs.nixlore.dev>
References: <42068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42068#issuecomment-397808526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42068&attempt_id=903e0b43-4ab6-4feb-89d0-b57293ca99af)

Attempted: etherape

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9l42jighvifgk32yqlvr2yp0ifmfajix-etherape-0.9.18
shrinking /nix/store/9l42jighvifgk32yqlvr2yp0ifmfajix-etherape-0.9.18/bin/etherape
gzipping man pages under /nix/store/9l42jighvifgk32yqlvr2yp0ifmfajix-etherape-0.9.18/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9l42jighvifgk32yqlvr2yp0ifmfajix-etherape-0.9.18/bin
patching script interpreter paths in /nix/store/9l42jighvifgk32yqlvr2yp0ifmfajix-etherape-0.9.18
checking for references to /build in /nix/store/9l42jighvifgk32yqlvr2yp0ifmfajix-etherape-0.9.18...
/nix/store/9l42jighvifgk32yqlvr2yp0ifmfajix-etherape-0.9.18
```
