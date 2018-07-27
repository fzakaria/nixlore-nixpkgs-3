From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grv: 0.1.2 -> 0.2.0
Date: Fri, 27 Jul 2018 13:01:45 +0000
Message-ID: <44137.c408411766@nixpkgs.nixlore.dev>
In-Reply-To: <44137@nixpkgs.nixlore.dev>
References: <44137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44137#issuecomment-408411766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44137&attempt_id=84a1c65a-3615-4272-a4c1-be21f1ab97e3)

Attempted: blsd, libgit2_0_27

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/401d35lyhf9gh2l35i39ss67mxc3q79q-blsd-2017-07-27-bin
shrinking /nix/store/401d35lyhf9gh2l35i39ss67mxc3q79q-blsd-2017-07-27-bin/bin/blsd
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/401d35lyhf9gh2l35i39ss67mxc3q79q-blsd-2017-07-27-bin/bin
patching script interpreter paths in /nix/store/401d35lyhf9gh2l35i39ss67mxc3q79q-blsd-2017-07-27-bin
checking for references to /build in /nix/store/401d35lyhf9gh2l35i39ss67mxc3q79q-blsd-2017-07-27-bin...
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
/nix/store/401d35lyhf9gh2l35i39ss67mxc3q79q-blsd-2017-07-27-bin
/nix/store/25zj3hr7y5s7jhhmna0n3ykv6xri054v-libgit2-0.27.3
```
