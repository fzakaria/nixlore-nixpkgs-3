From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jameica: init at 2.8.1
Date: Sun, 12 Aug 2018 19:45:51 +0000
Message-ID: <44943.c412367061@nixpkgs.nixlore.dev>
In-Reply-To: <44943@nixpkgs.nixlore.dev>
References: <44943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44943#issuecomment-412367061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44943&attempt_id=fef3fc68-71df-4d72-8873-f6826d6ffa1c)

Attempted: jameica

Partial log (click to expand)
```
installing
/nix/store/50if0y1nppchxnjq2kyg8mj491js27is-jameica.desktop
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l06cf9n61x088w31z12x8va1bwjp9h96-jameica-2.8.1-449
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l06cf9n61x088w31z12x8va1bwjp9h96-jameica-2.8.1-449/lib  /nix/store/l06cf9n61x088w31z12x8va1bwjp9h96-jameica-2.8.1-449/libexec  /nix/store/l06cf9n61x088w31z12x8va1bwjp9h96-jameica-2.8.1-449/bin
patching script interpreter paths in /nix/store/l06cf9n61x088w31z12x8va1bwjp9h96-jameica-2.8.1-449
checking for references to /build in /nix/store/l06cf9n61x088w31z12x8va1bwjp9h96-jameica-2.8.1-449...
/nix/store/l06cf9n61x088w31z12x8va1bwjp9h96-jameica-2.8.1-449
```
