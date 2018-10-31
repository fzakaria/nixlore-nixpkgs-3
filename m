From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simgrid: 3.20 -> 3.21
Date: Wed, 31 Oct 2018 20:12:08 +0000
Message-ID: <49547.c434831016@nixpkgs.nixlore.dev>
In-Reply-To: <49547@nixpkgs.nixlore.dev>
References: <49547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49547#issuecomment-434831016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49547&attempt_id=d3a0a5c8-f75e-401e-95f5-34f5049fb698)

Attempted: simgrid

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/pnkf1gbl4gidg07jzcbv7pjyxca38gk1-simgrid-3.21
shrinking /nix/store/pnkf1gbl4gidg07jzcbv7pjyxca38gk1-simgrid-3.21/bin/graphicator
shrinking /nix/store/pnkf1gbl4gidg07jzcbv7pjyxca38gk1-simgrid-3.21/lib/libsimgrid.so.3.21
shrinking /nix/store/pnkf1gbl4gidg07jzcbv7pjyxca38gk1-simgrid-3.21/lib/simgrid/smpimain
gzipping man pages under /nix/store/pnkf1gbl4gidg07jzcbv7pjyxca38gk1-simgrid-3.21/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pnkf1gbl4gidg07jzcbv7pjyxca38gk1-simgrid-3.21/lib  /nix/store/pnkf1gbl4gidg07jzcbv7pjyxca38gk1-simgrid-3.21/bin
patching script interpreter paths in /nix/store/pnkf1gbl4gidg07jzcbv7pjyxca38gk1-simgrid-3.21
checking for references to /build in /nix/store/pnkf1gbl4gidg07jzcbv7pjyxca38gk1-simgrid-3.21...
/nix/store/pnkf1gbl4gidg07jzcbv7pjyxca38gk1-simgrid-3.21
```
