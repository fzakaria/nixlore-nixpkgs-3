From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxterminal: switch to using GTK3
Date: Sun, 25 Feb 2018 09:54:42 +0000
Message-ID: <35531.c368296776@nixpkgs.nixlore.dev>
In-Reply-To: <35531@nixpkgs.nixlore.dev>
References: <35531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35531#issuecomment-368296776
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35531&attempt_id=4f4b757b-748c-494d-b172-0b22ceb38606)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h5las56ja3rqfjx2h3z56as9s7cn2p0n-lxterminal-0.3.1
shrinking /nix/store/h5las56ja3rqfjx2h3z56as9s7cn2p0n-lxterminal-0.3.1/bin/lxterminal
gzipping man pages under /nix/store/h5las56ja3rqfjx2h3z56as9s7cn2p0n-lxterminal-0.3.1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h5las56ja3rqfjx2h3z56as9s7cn2p0n-lxterminal-0.3.1/bin 
patching script interpreter paths in /nix/store/h5las56ja3rqfjx2h3z56as9s7cn2p0n-lxterminal-0.3.1
checking for references to /tmp/nix-build-lxterminal-0.3.1.drv-0 in /nix/store/h5las56ja3rqfjx2h3z56as9s7cn2p0n-lxterminal-0.3.1...
/nix/store/h5las56ja3rqfjx2h3z56as9s7cn2p0n-lxterminal-0.3.1
```
