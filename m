From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pan: update 0.139 -> 0.144, fix crash on startup, dep and feature wrangling.
Date: Wed, 21 Mar 2018 13:14:51 +0000
Message-ID: <37561.c374932067@nixpkgs.nixlore.dev>
In-Reply-To: <37561@nixpkgs.nixlore.dev>
References: <37561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37561#issuecomment-374932067
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37561&attempt_id=4f9c2037-83f1-4a72-8881-11486804637f)

Attempted: pan

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4h09xl65fiwr5vjd3g88g445z5nfjsf0-pan-0.144
shrinking /nix/store/4h09xl65fiwr5vjd3g88g445z5nfjsf0-pan-0.144/bin/.pan-wrapped
gzipping man pages under /nix/store/4h09xl65fiwr5vjd3g88g445z5nfjsf0-pan-0.144/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4h09xl65fiwr5vjd3g88g445z5nfjsf0-pan-0.144/bin
patching script interpreter paths in /nix/store/4h09xl65fiwr5vjd3g88g445z5nfjsf0-pan-0.144
checking for references to /build in /nix/store/4h09xl65fiwr5vjd3g88g445z5nfjsf0-pan-0.144...
/nix/store/4h09xl65fiwr5vjd3g88g445z5nfjsf0-pan-0.144
```
