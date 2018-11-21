From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] Misc fixes
Date: Wed, 21 Nov 2018 04:37:35 +0000
Message-ID: <50867.c440527586@nixpkgs.nixlore.dev>
In-Reply-To: <50867@nixpkgs.nixlore.dev>
References: <50867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50867#issuecomment-440527586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50867&attempt_id=959161c0-46b4-4987-b615-17140cfa8289)

Attempted: fontconfig, mdbtools, nspr

The following builds were skipped because they don't evaluate on x86_64-darwin: ao, libtirpc

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-mdbtools-0.7.1.drv-0/source'
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/f3bww2h2rdbhpnqial9ji3b53h2jmgm7-mdbtools-0.7.1/share/man/
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/f3bww2h2rdbhpnqial9ji3b53h2jmgm7-mdbtools-0.7.1/lib  /nix/store/f3bww2h2rdbhpnqial9ji3b53h2jmgm7-mdbtools-0.7.1/bin
patching script interpreter paths in /nix/store/f3bww2h2rdbhpnqial9ji3b53h2jmgm7-mdbtools-0.7.1
/nix/store/gxmxvbd6zqrfgfr7f7czvhlxs99f3fv6-fontconfig-2.12.6-bin
/nix/store/f3bww2h2rdbhpnqial9ji3b53h2jmgm7-mdbtools-0.7.1
/nix/store/cpl6pkkp6aq4brcw5r7sf9h3qhjl3vrs-nspr-4.20
```
