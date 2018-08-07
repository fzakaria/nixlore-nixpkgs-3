From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-status: 1.1.1 -> 1.1.2
Date: Tue, 07 Aug 2018 19:20:21 +0000
Message-ID: <44609.c411171420@nixpkgs.nixlore.dev>
In-Reply-To: <44609@nixpkgs.nixlore.dev>
References: <44609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44609#issuecomment-411171420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44609&attempt_id=5f1e99e1-18f1-4afc-ac1a-1151a0a2a3e3)

Attempted: dwm-status

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ywx4hsdl237d2jck2qjklmrqcycv5gm4-dwm-status-1.1.2
shrinking /nix/store/ywx4hsdl237d2jck2qjklmrqcycv5gm4-dwm-status-1.1.2/bin/.dwm-status-wrapped
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ywx4hsdl237d2jck2qjklmrqcycv5gm4-dwm-status-1.1.2/bin
patching script interpreter paths in /nix/store/ywx4hsdl237d2jck2qjklmrqcycv5gm4-dwm-status-1.1.2
checking for references to /build in /nix/store/ywx4hsdl237d2jck2qjklmrqcycv5gm4-dwm-status-1.1.2...
/nix/store/ywx4hsdl237d2jck2qjklmrqcycv5gm4-dwm-status-1.1.2
```
