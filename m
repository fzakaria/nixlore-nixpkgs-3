From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] distrobuilder: 2018_04_28 -> 2018_06_29
Date: Sat, 30 Jun 2018 16:45:11 +0000
Message-ID: <42810.c401552456@nixpkgs.nixlore.dev>
In-Reply-To: <42810@nixpkgs.nixlore.dev>
References: <42810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42810#issuecomment-401552456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42810&attempt_id=5c6ff1bf-2a46-492a-a73a-c2651ada82e7)

Attempted: distrobuilder

Partial log (click to expand)
```
shrinking /nix/store/0sk8jscgh6k2js85mn2yigzyggwwy0mw-distrobuilder-2018_06_29-bin/bin/.distrobuilder-wrapped
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0sk8jscgh6k2js85mn2yigzyggwwy0mw-distrobuilder-2018_06_29-bin/bin
patching script interpreter paths in /nix/store/0sk8jscgh6k2js85mn2yigzyggwwy0mw-distrobuilder-2018_06_29-bin
checking for references to /build in /nix/store/0sk8jscgh6k2js85mn2yigzyggwwy0mw-distrobuilder-2018_06_29-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/qxcjqs2j9yvkrq9y3zqngnf71mpc9cmg-distrobuilder-2018_06_29
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qxcjqs2j9yvkrq9y3zqngnf71mpc9cmg-distrobuilder-2018_06_29
checking for references to /build in /nix/store/qxcjqs2j9yvkrq9y3zqngnf71mpc9cmg-distrobuilder-2018_06_29...
/nix/store/0sk8jscgh6k2js85mn2yigzyggwwy0mw-distrobuilder-2018_06_29-bin
```
