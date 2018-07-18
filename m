From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-panel: 1.21.0 -> 1.21.1
Date: Wed, 18 Jul 2018 17:25:26 +0000
Message-ID: <43749.c406010441@nixpkgs.nixlore.dev>
In-Reply-To: <43749@nixpkgs.nixlore.dev>
References: <43749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43749#issuecomment-406010441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43749&attempt_id=d403c40f-ab7e-4b78-b483-86a0da14e39f)

Attempted: mate.mate-panel

Partial log (click to expand)
```
/nix/store/m18j351q7d1icpmbkyw9v5rhif074n0v-mate-panel-1.21.1
shrinking /nix/store/m18j351q7d1icpmbkyw9v5rhif074n0v-mate-panel-1.21.1/bin/.mate-panel-wrapped
shrinking /nix/store/m18j351q7d1icpmbkyw9v5rhif074n0v-mate-panel-1.21.1/bin/.mate-panel-test-applets-wrapped
shrinking /nix/store/m18j351q7d1icpmbkyw9v5rhif074n0v-mate-panel-1.21.1/bin/.mate-desktop-item-edit-wrapped
shrinking /nix/store/m18j351q7d1icpmbkyw9v5rhif074n0v-mate-panel-1.21.1/lib/libmate-panel-applet-4.so.1.0.1
gzipping man pages under /nix/store/m18j351q7d1icpmbkyw9v5rhif074n0v-mate-panel-1.21.1/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m18j351q7d1icpmbkyw9v5rhif074n0v-mate-panel-1.21.1/lib  /nix/store/m18j351q7d1icpmbkyw9v5rhif074n0v-mate-panel-1.21.1/libexec  /nix/store/m18j351q7d1icpmbkyw9v5rhif074n0v-mate-panel-1.21.1/bin
patching script interpreter paths in /nix/store/m18j351q7d1icpmbkyw9v5rhif074n0v-mate-panel-1.21.1
checking for references to /build in /nix/store/m18j351q7d1icpmbkyw9v5rhif074n0v-mate-panel-1.21.1...
```
