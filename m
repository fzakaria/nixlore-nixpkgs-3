From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enyo-doom: init at 1.05
Date: Sat, 07 Apr 2018 21:45:29 +0000
Message-ID: <38572.c379501435@nixpkgs.nixlore.dev>
In-Reply-To: <38572@nixpkgs.nixlore.dev>
References: <38572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38572#issuecomment-379501435
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38572&attempt_id=139b2e03-e340-4653-9af5-d2eaa133d790)

Attempted: enyo-doom

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b09jjm9a7pvdnl1mp0h04vj9z2ryfy41-enyo-doom-1.05
shrinking /nix/store/b09jjm9a7pvdnl1mp0h04vj9z2ryfy41-enyo-doom-1.05/bin/enyo-doom
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b09jjm9a7pvdnl1mp0h04vj9z2ryfy41-enyo-doom-1.05/bin
patching script interpreter paths in /nix/store/b09jjm9a7pvdnl1mp0h04vj9z2ryfy41-enyo-doom-1.05
checking for references to /tmp/nix-build-enyo-doom-1.05.drv-0 in /nix/store/b09jjm9a7pvdnl1mp0h04vj9z2ryfy41-enyo-doom-1.05...
postPatchMkspecs
/nix/store/b09jjm9a7pvdnl1mp0h04vj9z2ryfy41-enyo-doom-1.05
```
