From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confclerk: 0.6.1 -> 0.6.4
Date: Sun, 08 Apr 2018 01:29:47 +0000
Message-ID: <38584.c379511596@nixpkgs.nixlore.dev>
In-Reply-To: <38584@nixpkgs.nixlore.dev>
References: <38584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38584#issuecomment-379511596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38584&attempt_id=12c8660d-95c7-428f-a087-4255fed20662)

Attempted: confclerk

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r8p6g80aawh16ixw0f29k3y88z3gjwkh-confclerk-0.6.4
shrinking /nix/store/r8p6g80aawh16ixw0f29k3y88z3gjwkh-confclerk-0.6.4/bin/confclerk
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r8p6g80aawh16ixw0f29k3y88z3gjwkh-confclerk-0.6.4/bin
patching script interpreter paths in /nix/store/r8p6g80aawh16ixw0f29k3y88z3gjwkh-confclerk-0.6.4
checking for references to /tmp/nix-build-confclerk-0.6.4.drv-0 in /nix/store/r8p6g80aawh16ixw0f29k3y88z3gjwkh-confclerk-0.6.4...
/nix/store/r8p6g80aawh16ixw0f29k3y88z3gjwkh-confclerk-0.6.4
```
