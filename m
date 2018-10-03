From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeself: backport megastep/makeself#142
Date: Wed, 03 Oct 2018 17:36:30 +0000
Message-ID: <45285.c426727993@nixpkgs.nixlore.dev>
In-Reply-To: <45285@nixpkgs.nixlore.dev>
References: <45285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45285#issuecomment-426727993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45285&attempt_id=783d6f13-7e27-49b1-9658-7241f3f2c42d)

Attempted: makeself

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6vinvl5va09gwd5zi5s7g54xs9ns0l93-makeself-2.4.0
gzipping man pages under /nix/store/6vinvl5va09gwd5zi5s7g54xs9ns0l93-makeself-2.4.0/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6vinvl5va09gwd5zi5s7g54xs9ns0l93-makeself-2.4.0/bin
patching script interpreter paths in /nix/store/6vinvl5va09gwd5zi5s7g54xs9ns0l93-makeself-2.4.0
/nix/store/6vinvl5va09gwd5zi5s7g54xs9ns0l93-makeself-2.4.0/bin/makeself: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/6vinvl5va09gwd5zi5s7g54xs9ns0l93-makeself-2.4.0...
/nix/store/6vinvl5va09gwd5zi5s7g54xs9ns0l93-makeself-2.4.0
```
