From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-bridge: init at 1.0.5-1
Date: Fri, 03 Aug 2018 13:13:25 +0000
Message-ID: <44346.c410249104@nixpkgs.nixlore.dev>
In-Reply-To: <44346@nixpkgs.nixlore.dev>
References: <44346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44346#issuecomment-410249104
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44346&attempt_id=6b7923af-8666-4a46-9932-b86c5f67c2b8)

Attempted: protonmail-bridge

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8lj129ijlw2l4smah3wid8qz45ikq8bs-protonmail-bridge-1.0.5-1
shrinking /nix/store/8lj129ijlw2l4smah3wid8qz45ikq8bs-protonmail-bridge-1.0.5-1/lib/Desktop-Bridge
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8lj129ijlw2l4smah3wid8qz45ikq8bs-protonmail-bridge-1.0.5-1/lib  /nix/store/8lj129ijlw2l4smah3wid8qz45ikq8bs-protonmail-bridge-1.0.5-1/bin
patching script interpreter paths in /nix/store/8lj129ijlw2l4smah3wid8qz45ikq8bs-protonmail-bridge-1.0.5-1
/nix/store/8lj129ijlw2l4smah3wid8qz45ikq8bs-protonmail-bridge-1.0.5-1/lib/Desktop-Bridge.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/8lj129ijlw2l4smah3wid8qz45ikq8bs-protonmail-bridge-1.0.5-1...
/nix/store/8lj129ijlw2l4smah3wid8qz45ikq8bs-protonmail-bridge-1.0.5-1
```
