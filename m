From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] girara: 0.2.9 -> 0.3.0
Date: Thu, 24 May 2018 23:50:41 +0000
Message-ID: <41063.c391899994@nixpkgs.nixlore.dev>
In-Reply-To: <41063@nixpkgs.nixlore.dev>
References: <41063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41063#issuecomment-391899994
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41063&attempt_id=8caf52cb-6eda-4397-bfa0-6e33c5635583)

Attempted: girara

Partial log (click to expand)
```
Running custom install script '/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/bin/python3.6m /nix/store/lp42lx7il9vr69j07qzlz5f8ifixrb9w-meson-0.45.1/bin/meson --internal gettext install --subdir=po --localedir=share/locale --pkgname=libgirara-gtk3-3'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sd2h3v53hxkijrlc7xahlrjpa80vrbb7-girara-0.3.0
shrinking /nix/store/sd2h3v53hxkijrlc7xahlrjpa80vrbb7-girara-0.3.0/lib/libgirara-gtk3.so.3.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sd2h3v53hxkijrlc7xahlrjpa80vrbb7-girara-0.3.0/lib
patching script interpreter paths in /nix/store/sd2h3v53hxkijrlc7xahlrjpa80vrbb7-girara-0.3.0
checking for references to /build in /nix/store/sd2h3v53hxkijrlc7xahlrjpa80vrbb7-girara-0.3.0...
/nix/store/sd2h3v53hxkijrlc7xahlrjpa80vrbb7-girara-0.3.0
```
