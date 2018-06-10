From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack: 3.6.0 -> 3.6.1
Date: Sun, 10 Jun 2018 08:29:53 +0000
Message-ID: <41778.c396031323@nixpkgs.nixlore.dev>
In-Reply-To: <41778@nixpkgs.nixlore.dev>
References: <41778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41778#issuecomment-396031323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41778&attempt_id=19e8d8b7-95c9-4f79-ae1f-fb4f8926c2bc)

Attempted: nethack

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/080lchi7zi8d968vfik18i5fnlhdxrhi-nethack-3.6.1
shrinking /nix/store/080lchi7zi8d968vfik18i5fnlhdxrhi-nethack-3.6.1/games/lib/nethackdir/nethack
shrinking /nix/store/080lchi7zi8d968vfik18i5fnlhdxrhi-nethack-3.6.1/games/lib/nethackdir/recover
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/080lchi7zi8d968vfik18i5fnlhdxrhi-nethack-3.6.1/bin
patching script interpreter paths in /nix/store/080lchi7zi8d968vfik18i5fnlhdxrhi-nethack-3.6.1
/nix/store/080lchi7zi8d968vfik18i5fnlhdxrhi-nethack-3.6.1/games/nethack: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/080lchi7zi8d968vfik18i5fnlhdxrhi-nethack-3.6.1...
/nix/store/080lchi7zi8d968vfik18i5fnlhdxrhi-nethack-3.6.1
```
