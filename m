From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncmpc: 0.29 -> 0.30
Date: Tue, 10 Apr 2018 23:25:44 +0000
Message-ID: <38707.c380278617@nixpkgs.nixlore.dev>
In-Reply-To: <38707@nixpkgs.nixlore.dev>
References: <38707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38707#issuecomment-380278617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38707&attempt_id=a5ce7233-3d35-4cab-8028-9e9b026df7ec)

Attempted: ncmpc

Partial log (click to expand)
```
Running custom install script '/nix/store/dm6n8imydr8bdhr4j6l6wwfx8h99h781-python3-3.6.4/bin/python3.6m /nix/store/vi82qlf2nq88j04lzb17zw3n6cql0hbk-meson-0.44.0/bin/meson --internal gettext install --subdir=po --localedir=share/locale --pkgname=ncmpc'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5czznd9ncccddb923sc5yh7pmcd3nrvz-ncmpc-0.30
shrinking /nix/store/5czznd9ncccddb923sc5yh7pmcd3nrvz-ncmpc-0.30/bin/ncmpc
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5czznd9ncccddb923sc5yh7pmcd3nrvz-ncmpc-0.30/bin
patching script interpreter paths in /nix/store/5czznd9ncccddb923sc5yh7pmcd3nrvz-ncmpc-0.30
checking for references to /build in /nix/store/5czznd9ncccddb923sc5yh7pmcd3nrvz-ncmpc-0.30...
/nix/store/5czznd9ncccddb923sc5yh7pmcd3nrvz-ncmpc-0.30
```
