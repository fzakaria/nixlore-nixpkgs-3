From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gImageReader: 3.2.99 -> 3.3.0
Date: Sat, 10 Nov 2018 03:08:07 +0000
Message-ID: <50108.c437553686@nixpkgs.nixlore.dev>
In-Reply-To: <50108@nixpkgs.nixlore.dev>
References: <50108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50108#issuecomment-437553686
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50108&attempt_id=cdccc34d-453d-4f23-b7e2-b29539e6b1ab)

Attempted: gImageReader

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/5qklpadxzz0mcl6np16i9mlnp4hwgrn4-gImageReader-3.3.0/bin/gimagereader-gtk
shrinking RPATHs of ELF executables and libraries in /nix/store/5qklpadxzz0mcl6np16i9mlnp4hwgrn4-gImageReader-3.3.0
shrinking /nix/store/5qklpadxzz0mcl6np16i9mlnp4hwgrn4-gImageReader-3.3.0/bin/.gimagereader-gtk-wrapped
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5qklpadxzz0mcl6np16i9mlnp4hwgrn4-gImageReader-3.3.0/bin
patching script interpreter paths in /nix/store/5qklpadxzz0mcl6np16i9mlnp4hwgrn4-gImageReader-3.3.0
checking for references to /build in /nix/store/5qklpadxzz0mcl6np16i9mlnp4hwgrn4-gImageReader-3.3.0...
/nix/store/5qklpadxzz0mcl6np16i9mlnp4hwgrn4-gImageReader-3.3.0
```
