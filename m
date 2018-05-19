From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nms: init at 0.3.3
Date: Sat, 19 May 2018 21:25:17 +0000
Message-ID: <40707.c390433684@nixpkgs.nixlore.dev>
In-Reply-To: <40707@nixpkgs.nixlore.dev>
References: <40707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40707#issuecomment-390433684
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40707&attempt_id=dceffcc7-4297-4653-852c-d4ac075af925)

Attempted: nms

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qsmw7h9va5d7dzw9cakn0aspgnsrfv48-nms-0.3.3
shrinking /nix/store/qsmw7h9va5d7dzw9cakn0aspgnsrfv48-nms-0.3.3/bin/nms
shrinking /nix/store/qsmw7h9va5d7dzw9cakn0aspgnsrfv48-nms-0.3.3/bin/sneakers
gzipping man pages under /nix/store/qsmw7h9va5d7dzw9cakn0aspgnsrfv48-nms-0.3.3/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qsmw7h9va5d7dzw9cakn0aspgnsrfv48-nms-0.3.3/bin
patching script interpreter paths in /nix/store/qsmw7h9va5d7dzw9cakn0aspgnsrfv48-nms-0.3.3
checking for references to /build in /nix/store/qsmw7h9va5d7dzw9cakn0aspgnsrfv48-nms-0.3.3...
/nix/store/qsmw7h9va5d7dzw9cakn0aspgnsrfv48-nms-0.3.3
```
