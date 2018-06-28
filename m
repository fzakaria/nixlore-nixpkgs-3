From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-status: 1.0.0 -> 1.1.1
Date: Thu, 28 Jun 2018 11:10:02 +0000
Message-ID: <42682.c400999392@nixpkgs.nixlore.dev>
In-Reply-To: <42682@nixpkgs.nixlore.dev>
References: <42682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42682#issuecomment-400999392
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42682&attempt_id=65ce925e-0da5-46cf-b13c-480882c4ee92)

Attempted: dwm-status

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8ih5c62n38lkcq1pa26724r96jyy7hi2-dwm-status-1.1.1
shrinking /nix/store/8ih5c62n38lkcq1pa26724r96jyy7hi2-dwm-status-1.1.1/bin/.dwm-status-wrapped
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8ih5c62n38lkcq1pa26724r96jyy7hi2-dwm-status-1.1.1/bin
patching script interpreter paths in /nix/store/8ih5c62n38lkcq1pa26724r96jyy7hi2-dwm-status-1.1.1
checking for references to /build in /nix/store/8ih5c62n38lkcq1pa26724r96jyy7hi2-dwm-status-1.1.1...
/nix/store/8ih5c62n38lkcq1pa26724r96jyy7hi2-dwm-status-1.1.1
```
