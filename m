From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] girara: 0.2.9 -> 0.3.0
Date: Thu, 24 May 2018 23:51:13 +0000
Message-ID: <41063.c391900071@nixpkgs.nixlore.dev>
In-Reply-To: <41063@nixpkgs.nixlore.dev>
References: <41063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41063#issuecomment-391900071
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41063&attempt_id=dfd2a0e9-16ae-4a8c-b70f-74671422fa47)

Attempted: girara

Partial log (click to expand)
```
Running custom install script '/nix/store/qdcj04rnk8kb34zjrfzg8gfgl6svfcr8-python3-3.6.5/bin/python3.6m /nix/store/1kqfl6l9ny2fa452k3h2pqh1hjccz9i5-meson-0.45.1/bin/meson --internal gettext install --subdir=po --localedir=share/locale --pkgname=libgirara-gtk3-3'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sx5cnrfsxx4sw3wdisdxrxqpz26wpi32-girara-0.3.0
shrinking /nix/store/sx5cnrfsxx4sw3wdisdxrxqpz26wpi32-girara-0.3.0/lib/libgirara-gtk3.so.3.1
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sx5cnrfsxx4sw3wdisdxrxqpz26wpi32-girara-0.3.0/lib
patching script interpreter paths in /nix/store/sx5cnrfsxx4sw3wdisdxrxqpz26wpi32-girara-0.3.0
checking for references to /build in /nix/store/sx5cnrfsxx4sw3wdisdxrxqpz26wpi32-girara-0.3.0...
/nix/store/sx5cnrfsxx4sw3wdisdxrxqpz26wpi32-girara-0.3.0
```
