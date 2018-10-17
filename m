From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Let folks try xi-editor (`xi-core`) and various front-ends.
Date: Wed, 17 Oct 2018 18:55:02 +0000
Message-ID: <48593.c430747321@nixpkgs.nixlore.dev>
In-Reply-To: <48593@nixpkgs.nixlore.dev>
References: <48593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48593#issuecomment-430747321
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48593&attempt_id=2727102f-0b9a-49ac-ab39-ce367a9340f4)

Attempted: kod, xi-core, xi-gtk

Partial log (click to expand)
```
shrinking /nix/store/da6nfkwy2xavk069xgbyw22dy61nqh84-xi-gtk-2018-07-30/bin/.xi-gtk-wrapped
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/da6nfkwy2xavk069xgbyw22dy61nqh84-xi-gtk-2018-07-30/bin
patching script interpreter paths in /nix/store/da6nfkwy2xavk069xgbyw22dy61nqh84-xi-gtk-2018-07-30
checking for references to /build in /nix/store/da6nfkwy2xavk069xgbyw22dy61nqh84-xi-gtk-2018-07-30...
Wrapping program /nix/store/da6nfkwy2xavk069xgbyw22dy61nqh84-xi-gtk-2018-07-30/bin/xi-gtk
Wrapping program /nix/store/da6nfkwy2xavk069xgbyw22dy61nqh84-xi-gtk-2018-07-30/bin/.xi-gtk-wrapped
/nix/store/a5l6j917l8wym33da2i7lkbgg88qslzr-kod-unstable-2018-10-16-bin
/nix/store/3mac0cibk7iq842mzq2v9mj5anah43ia-xi-core-2018-10-16
/nix/store/da6nfkwy2xavk069xgbyw22dy61nqh84-xi-gtk-2018-07-30
```
