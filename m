From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] girara: 0.3.0 -> 0.3.1
Date: Wed, 03 Oct 2018 19:39:51 +0000
Message-ID: <47798.c426771855@nixpkgs.nixlore.dev>
In-Reply-To: <47798@nixpkgs.nixlore.dev>
References: <47798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47798#issuecomment-426771855
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47798&attempt_id=a0292fa5-c278-4fd4-8766-a5d14673c480)

Attempted: girara

Partial log (click to expand)
```
Running custom install script '/nix/store/0cymph4p1781g26ihhldnz74wzi0m2y0-python3-3.6.6/bin/python3.6m /nix/store/w7r7ldvhr4mgn9fxaxl20law4vx76ixv-meson-0.46.1/bin/meson --internal gettext install --subdir=po --localedir=share/locale --pkgname=libgirara-gtk3-3'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fafd0br52xwv4lxnlw9p6xhdifmnjacp-girara-0.3.1
shrinking /nix/store/fafd0br52xwv4lxnlw9p6xhdifmnjacp-girara-0.3.1/lib/libgirara-gtk3.so.3.1
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fafd0br52xwv4lxnlw9p6xhdifmnjacp-girara-0.3.1/lib
patching script interpreter paths in /nix/store/fafd0br52xwv4lxnlw9p6xhdifmnjacp-girara-0.3.1
checking for references to /build in /nix/store/fafd0br52xwv4lxnlw9p6xhdifmnjacp-girara-0.3.1...
/nix/store/fafd0br52xwv4lxnlw9p6xhdifmnjacp-girara-0.3.1
```
