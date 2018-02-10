From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eschalot: init at 2018-01-19
Date: Sat, 10 Feb 2018 01:14:47 +0000
Message-ID: <34773.c364613026@nixpkgs.nixlore.dev>
In-Reply-To: <34773@nixpkgs.nixlore.dev>
References: <34773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34773#issuecomment-364613026
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34773&attempt_id=6bb23903-45cf-4daf-bd1d-a9e9620a46d1)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3pv7vmx2z3slrlihhyvyyv8rcxv0w02v-eschalot-2018-01-19
shrinking /nix/store/3pv7vmx2z3slrlihhyvyyv8rcxv0w02v-eschalot-2018-01-19/bin/worgen
shrinking /nix/store/3pv7vmx2z3slrlihhyvyyv8rcxv0w02v-eschalot-2018-01-19/bin/eschalot
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3pv7vmx2z3slrlihhyvyyv8rcxv0w02v-eschalot-2018-01-19/bin
patching script interpreter paths in /nix/store/3pv7vmx2z3slrlihhyvyyv8rcxv0w02v-eschalot-2018-01-19
checking for references to /build in /nix/store/3pv7vmx2z3slrlihhyvyyv8rcxv0w02v-eschalot-2018-01-19...
/nix/store/3pv7vmx2z3slrlihhyvyyv8rcxv0w02v-eschalot-2018-01-19
```
