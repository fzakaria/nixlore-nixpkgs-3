From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] accountsservice: 0.6.50 -> 0.6.54
Date: Tue, 09 Oct 2018 20:00:04 +0000
Message-ID: <48112.c428330335@nixpkgs.nixlore.dev>
In-Reply-To: <48112@nixpkgs.nixlore.dev>
References: <48112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48112#issuecomment-428330335
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48112&attempt_id=f4d0f2f9-8e79-43dc-bbc1-973063e3bf34)

Attempted: accountsservice

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v02gvx54k7fcc4mb53q4l9487fdfavaq-accountsservice-0.6.54
shrinking /nix/store/v02gvx54k7fcc4mb53q4l9487fdfavaq-accountsservice-0.6.54/lib/libaccountsservice.so.0.0.0
shrinking /nix/store/v02gvx54k7fcc4mb53q4l9487fdfavaq-accountsservice-0.6.54/libexec/.accounts-daemon-wrapped
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v02gvx54k7fcc4mb53q4l9487fdfavaq-accountsservice-0.6.54/lib  /nix/store/v02gvx54k7fcc4mb53q4l9487fdfavaq-accountsservice-0.6.54/libexec
patching script interpreter paths in /nix/store/v02gvx54k7fcc4mb53q4l9487fdfavaq-accountsservice-0.6.54
checking for references to /build in /nix/store/v02gvx54k7fcc4mb53q4l9487fdfavaq-accountsservice-0.6.54...
/nix/store/v02gvx54k7fcc4mb53q4l9487fdfavaq-accountsservice-0.6.54
```
