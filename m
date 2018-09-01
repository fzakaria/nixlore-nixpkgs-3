From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: 1.2.2 -> 2.0.0
Date: Sat, 01 Sep 2018 03:57:32 +0000
Message-ID: <45806.c417830614@nixpkgs.nixlore.dev>
In-Reply-To: <45806@nixpkgs.nixlore.dev>
References: <45806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45806#issuecomment-417830614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45806&attempt_id=169233bc-2a10-411e-9db8-4c1ce9b00e4b)

Attempted: opam

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/7mib3v4lccpggaa3swgg38f08iv94y1j-opam-2.0.0/lib  /nix/store/7mib3v4lccpggaa3swgg38f08iv94y1j-opam-2.0.0/bin
patching script interpreter paths in /nix/store/7mib3v4lccpggaa3swgg38f08iv94y1j-opam-2.0.0
checking for references to /build in /nix/store/7mib3v4lccpggaa3swgg38f08iv94y1j-opam-2.0.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/ycnh6xlrykr66hnl5faycavpc9z3ghln-opam-2.0.0-installer
shrinking /nix/store/ycnh6xlrykr66hnl5faycavpc9z3ghln-opam-2.0.0-installer/bin/opam-installer
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ycnh6xlrykr66hnl5faycavpc9z3ghln-opam-2.0.0-installer/lib  /nix/store/ycnh6xlrykr66hnl5faycavpc9z3ghln-opam-2.0.0-installer/bin
patching script interpreter paths in /nix/store/ycnh6xlrykr66hnl5faycavpc9z3ghln-opam-2.0.0-installer
checking for references to /build in /nix/store/ycnh6xlrykr66hnl5faycavpc9z3ghln-opam-2.0.0-installer...
/nix/store/7mib3v4lccpggaa3swgg38f08iv94y1j-opam-2.0.0
```
