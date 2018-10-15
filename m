From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttyplot: init at 1.0
Date: Mon, 15 Oct 2018 20:20:25 +0000
Message-ID: <48482.c429998837@nixpkgs.nixlore.dev>
In-Reply-To: <48482@nixpkgs.nixlore.dev>
References: <48482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48482#issuecomment-429998837
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48482&attempt_id=3a6ed109-29b1-4e38-9669-b72054776903)

Attempted: ttyplot

Partial log (click to expand)
```
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3pkgfsamr242l43v8w3b6xkcr3p4syag-ttyplot-1.0
shrinking /nix/store/3pkgfsamr242l43v8w3b6xkcr3p4syag-ttyplot-1.0/bin/ttyplot
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3pkgfsamr242l43v8w3b6xkcr3p4syag-ttyplot-1.0/bin
patching script interpreter paths in /nix/store/3pkgfsamr242l43v8w3b6xkcr3p4syag-ttyplot-1.0
checking for references to /build in /nix/store/3pkgfsamr242l43v8w3b6xkcr3p4syag-ttyplot-1.0...
/nix/store/3pkgfsamr242l43v8w3b6xkcr3p4syag-ttyplot-1.0
```
