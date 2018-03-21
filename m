From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pan: update 0.139 -> 0.144, fix crash on startup, dep and feature wrangling.
Date: Wed, 21 Mar 2018 13:33:39 +0000
Message-ID: <37561.c374937531@nixpkgs.nixlore.dev>
In-Reply-To: <37561@nixpkgs.nixlore.dev>
References: <37561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37561#issuecomment-374937531
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37561&attempt_id=a085f67f-cc4b-4eaa-a3ff-afb6163b00cf)

Attempted: pan

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3a78qk2fxc2m1kr31mb35c69wg3r2vvq-pan-0.144
shrinking /nix/store/3a78qk2fxc2m1kr31mb35c69wg3r2vvq-pan-0.144/bin/.pan-wrapped
gzipping man pages under /nix/store/3a78qk2fxc2m1kr31mb35c69wg3r2vvq-pan-0.144/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3a78qk2fxc2m1kr31mb35c69wg3r2vvq-pan-0.144/bin
patching script interpreter paths in /nix/store/3a78qk2fxc2m1kr31mb35c69wg3r2vvq-pan-0.144
checking for references to /build in /nix/store/3a78qk2fxc2m1kr31mb35c69wg3r2vvq-pan-0.144...
/nix/store/3a78qk2fxc2m1kr31mb35c69wg3r2vvq-pan-0.144
```
