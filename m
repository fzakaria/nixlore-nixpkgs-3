From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Antimony
Date: Mon, 10 Sep 2018 15:33:53 +0000
Message-ID: <46486.c419956822@nixpkgs.nixlore.dev>
In-Reply-To: <46486@nixpkgs.nixlore.dev>
References: <46486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46486#issuecomment-419956822
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46486&attempt_id=c5782e59-a38a-4c8f-a173-34dde513118f)

Attempted: antimony

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2pi46k637avr5cq2lckmf9lbz8pnvlx9-antimony-2018-07-17
shrinking /nix/store/2pi46k637avr5cq2lckmf9lbz8pnvlx9-antimony-2018-07-17/bin/antimony
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2pi46k637avr5cq2lckmf9lbz8pnvlx9-antimony-2018-07-17/bin
patching script interpreter paths in /nix/store/2pi46k637avr5cq2lckmf9lbz8pnvlx9-antimony-2018-07-17
checking for references to /build in /nix/store/2pi46k637avr5cq2lckmf9lbz8pnvlx9-antimony-2018-07-17...
postPatchMkspecs
/nix/store/2pi46k637avr5cq2lckmf9lbz8pnvlx9-antimony-2018-07-17
```
