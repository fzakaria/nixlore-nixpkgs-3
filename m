From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xosview2: 2.2.2 -> 2.3.0
Date: Sun, 18 Nov 2018 23:11:05 +0000
Message-ID: <50533.c439734742@nixpkgs.nixlore.dev>
In-Reply-To: <50533@nixpkgs.nixlore.dev>
References: <50533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50533#issuecomment-439734742
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50533&attempt_id=025c90f0-6493-449a-9755-9583088262fb)

Attempted: xosview2

Partial log (click to expand)
```
/nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c -m 0644 ./Xdefaults /nix/store/d7irma5c11dbvhhjdgv1aryi419f3vws-xosview2-2.3.0/share/X11/app-defaults/XOsview2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d7irma5c11dbvhhjdgv1aryi419f3vws-xosview2-2.3.0
shrinking /nix/store/d7irma5c11dbvhhjdgv1aryi419f3vws-xosview2-2.3.0/bin/xosview2
gzipping man pages under /nix/store/d7irma5c11dbvhhjdgv1aryi419f3vws-xosview2-2.3.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d7irma5c11dbvhhjdgv1aryi419f3vws-xosview2-2.3.0/bin
patching script interpreter paths in /nix/store/d7irma5c11dbvhhjdgv1aryi419f3vws-xosview2-2.3.0
checking for references to /build in /nix/store/d7irma5c11dbvhhjdgv1aryi419f3vws-xosview2-2.3.0...
/nix/store/d7irma5c11dbvhhjdgv1aryi419f3vws-xosview2-2.3.0
```
