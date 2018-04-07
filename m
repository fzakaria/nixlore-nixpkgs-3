From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enyo-doom: init at 1.05
Date: Sat, 07 Apr 2018 21:36:25 +0000
Message-ID: <38572.c379500952@nixpkgs.nixlore.dev>
In-Reply-To: <38572@nixpkgs.nixlore.dev>
References: <38572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38572#issuecomment-379500952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38572&attempt_id=f7dda10e-acd9-4414-bef1-5141ed811c94)

Attempted: enyo-doom

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5fpg8fnhbdayzdcld053ilb579q5q5f2-enyo-doom-1.05
shrinking /nix/store/5fpg8fnhbdayzdcld053ilb579q5q5f2-enyo-doom-1.05/bin/enyo-doom
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5fpg8fnhbdayzdcld053ilb579q5q5f2-enyo-doom-1.05/bin
patching script interpreter paths in /nix/store/5fpg8fnhbdayzdcld053ilb579q5q5f2-enyo-doom-1.05
checking for references to /build in /nix/store/5fpg8fnhbdayzdcld053ilb579q5q5f2-enyo-doom-1.05...
postPatchMkspecs
/nix/store/5fpg8fnhbdayzdcld053ilb579q5q5f2-enyo-doom-1.05
```
