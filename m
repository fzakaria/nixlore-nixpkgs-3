From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dde-calendar: init at 1.2.5
Date: Mon, 10 Sep 2018 03:12:12 +0000
Message-ID: <46460.c419775289@nixpkgs.nixlore.dev>
In-Reply-To: <46460@nixpkgs.nixlore.dev>
References: <46460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46460#issuecomment-419775289
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46460&attempt_id=4f5eb0a2-7eb8-401e-8e62-fc8325fc0afd)

Attempted: deepin.dde-calendar

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wqnhr8l9zr32knankzb0wp6gag9ckxxa-dde-calendar-1.2.5
shrinking /nix/store/wqnhr8l9zr32knankzb0wp6gag9ckxxa-dde-calendar-1.2.5/bin/dde-calendar
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wqnhr8l9zr32knankzb0wp6gag9ckxxa-dde-calendar-1.2.5/bin
patching script interpreter paths in /nix/store/wqnhr8l9zr32knankzb0wp6gag9ckxxa-dde-calendar-1.2.5
checking for references to /build in /nix/store/wqnhr8l9zr32knankzb0wp6gag9ckxxa-dde-calendar-1.2.5...
postPatchMkspecs
/nix/store/wqnhr8l9zr32knankzb0wp6gag9ckxxa-dde-calendar-1.2.5
```
