From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxterminal: 0.3.1 -> 0.3.2
Date: Wed, 03 Oct 2018 15:06:25 +0000
Message-ID: <47766.c426672285@nixpkgs.nixlore.dev>
In-Reply-To: <47766@nixpkgs.nixlore.dev>
References: <47766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47766#issuecomment-426672285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47766&attempt_id=41b9466f-fc2e-450b-be06-eefe0a3f55f1)

Attempted: lxterminal

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q2igp86vrgf80hwh3hbscbdb2cx3rza0-lxterminal-0.3.2
shrinking /nix/store/q2igp86vrgf80hwh3hbscbdb2cx3rza0-lxterminal-0.3.2/bin/lxterminal
gzipping man pages under /nix/store/q2igp86vrgf80hwh3hbscbdb2cx3rza0-lxterminal-0.3.2/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q2igp86vrgf80hwh3hbscbdb2cx3rza0-lxterminal-0.3.2/bin
patching script interpreter paths in /nix/store/q2igp86vrgf80hwh3hbscbdb2cx3rza0-lxterminal-0.3.2
checking for references to /build in /nix/store/q2igp86vrgf80hwh3hbscbdb2cx3rza0-lxterminal-0.3.2...
/nix/store/q2igp86vrgf80hwh3hbscbdb2cx3rza0-lxterminal-0.3.2
```
