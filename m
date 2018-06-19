From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] offlineimap: 7.2.0 -> 7.2.1
Date: Tue, 19 Jun 2018 11:21:14 +0000
Message-ID: <42223.c398364688@nixpkgs.nixlore.dev>
In-Reply-To: <42223@nixpkgs.nixlore.dev>
References: <42223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42223#issuecomment-398364688
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42223&attempt_id=638d502d-a2a5-46ff-9fbd-eba1a08b5a00)

Attempted: offlineimap

Partial log (click to expand)
```
a2x: chdir /private/tmp/nix-build-offlineimap-7.2.1.drv-0/source/docs
a2x: deleting /private/tmp/nix-build-offlineimap-7.2.1.drv-0/source/docs/offlineimapui.xml
make: Leaving directory '/private/tmp/nix-build-offlineimap-7.2.1.drv-0/source/docs'
post-installation fixup
gzipping man pages under /nix/store/nx9x8ap1lf3mf50yv79iwhxcc4xnlq81-offlineimap-7.2.1/share/man/
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nx9x8ap1lf3mf50yv79iwhxcc4xnlq81-offlineimap-7.2.1/lib  /nix/store/nx9x8ap1lf3mf50yv79iwhxcc4xnlq81-offlineimap-7.2.1/bin
patching script interpreter paths in /nix/store/nx9x8ap1lf3mf50yv79iwhxcc4xnlq81-offlineimap-7.2.1
wrapping `/nix/store/nx9x8ap1lf3mf50yv79iwhxcc4xnlq81-offlineimap-7.2.1/bin/offlineimap'...
/nix/store/nx9x8ap1lf3mf50yv79iwhxcc4xnlq81-offlineimap-7.2.1
```
