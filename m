From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vitetris: init at 0.57.2
Date: Mon, 27 Aug 2018 18:27:15 +0000
Message-ID: <45672.c416321697@nixpkgs.nixlore.dev>
In-Reply-To: <45672@nixpkgs.nixlore.dev>
References: <45672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45672#issuecomment-416321697
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45672&attempt_id=bdbd3881-c8fe-466d-ae91-b5c902e6d558)

Attempted: vitetris

Partial log (click to expand)
```
You may also wish to create the system-wide highscore file
with "make install-hiscores".
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d5zxjvsgrdrhfnsrzzf0ln0862f7xmvl-vitetris-0.57.2
shrinking /nix/store/d5zxjvsgrdrhfnsrzzf0ln0862f7xmvl-vitetris-0.57.2/bin/tetris
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d5zxjvsgrdrhfnsrzzf0ln0862f7xmvl-vitetris-0.57.2/bin
patching script interpreter paths in /nix/store/d5zxjvsgrdrhfnsrzzf0ln0862f7xmvl-vitetris-0.57.2
checking for references to /build in /nix/store/d5zxjvsgrdrhfnsrzzf0ln0862f7xmvl-vitetris-0.57.2...
/nix/store/d5zxjvsgrdrhfnsrzzf0ln0862f7xmvl-vitetris-0.57.2
```
