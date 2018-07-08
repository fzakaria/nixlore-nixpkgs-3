From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx-configtool: 0.4.9 -> 0.4.10
Date: Sun, 08 Jul 2018 11:20:06 +0000
Message-ID: <43203.c403280639@nixpkgs.nixlore.dev>
In-Reply-To: <43203@nixpkgs.nixlore.dev>
References: <43203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43203#issuecomment-403280639
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43203&attempt_id=80283c69-f8f5-470f-9062-eeab554135b0)

Attempted: fcitx-configtool

Partial log (click to expand)
```
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vi5yiqfdc1wsz9wfhix4qrvsxsl4hx2z-fcitx-configtool-0.4.10
shrinking /nix/store/vi5yiqfdc1wsz9wfhix4qrvsxsl4hx2z-fcitx-configtool-0.4.10/bin/.fcitx-config-gtk3-wrapped
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vi5yiqfdc1wsz9wfhix4qrvsxsl4hx2z-fcitx-configtool-0.4.10/bin
patching script interpreter paths in /nix/store/vi5yiqfdc1wsz9wfhix4qrvsxsl4hx2z-fcitx-configtool-0.4.10
checking for references to /build in /nix/store/vi5yiqfdc1wsz9wfhix4qrvsxsl4hx2z-fcitx-configtool-0.4.10...
/nix/store/vi5yiqfdc1wsz9wfhix4qrvsxsl4hx2z-fcitx-configtool-0.4.10
```
