From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Fri, 19 Oct 2018 02:22:18 +0000
Message-ID: <48637.c431224050@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-431224050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48637&attempt_id=f78497e7-63ae-49f4-9977-b62cb5da61e5)

Attempted: faba-icon-theme

Partial log (click to expand)
```
Installing subdir /build/source/Faba to /nix/store/h8w7fpbhvcs8wvpc32rqzcnyikj561lz-faba-icon-theme-4.3/share/icons/Faba
Running custom install script '/build/source/meson/post_install.py'
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h8w7fpbhvcs8wvpc32rqzcnyikj561lz-faba-icon-theme-4.3
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/h8w7fpbhvcs8wvpc32rqzcnyikj561lz-faba-icon-theme-4.3
checking for references to /build in /nix/store/h8w7fpbhvcs8wvpc32rqzcnyikj561lz-faba-icon-theme-4.3...
/nix/store/h8w7fpbhvcs8wvpc32rqzcnyikj561lz-faba-icon-theme-4.3
```
