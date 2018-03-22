From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vala=5F0=5F38:_0.38.4_=E2=86=92_0.38.8?=
Date: Thu, 22 Mar 2018 13:45:55 +0000
Message-ID: <36469.c375311178@nixpkgs.nixlore.dev>
In-Reply-To: <36469@nixpkgs.nixlore.dev>
References: <36469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36469#issuecomment-375311178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36469&attempt_id=1d6dd474-be84-4045-b1e4-4f4060963926)

Attempted: vala_0_38

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zw7b45fiz2i2qsvpijamp9gzqcanx47r-vala-0.38.8/lib  /nix/store/zw7b45fiz2i2qsvpijamp9gzqcanx47r-vala-0.38.8/bin
patching script interpreter paths in /nix/store/zw7b45fiz2i2qsvpijamp9gzqcanx47r-vala-0.38.8
/nix/store/zw7b45fiz2i2qsvpijamp9gzqcanx47r-vala-0.38.8/bin/vala-gen-introspect-0.38: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-vala-0.38.8.drv-0 in /nix/store/zw7b45fiz2i2qsvpijamp9gzqcanx47r-vala-0.38.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/pznsd5ga7rpqhka15b6jxirlnd190wpb-vala-0.38.8-devdoc
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/pznsd5ga7rpqhka15b6jxirlnd190wpb-vala-0.38.8-devdoc
checking for references to /tmp/nix-build-vala-0.38.8.drv-0 in /nix/store/pznsd5ga7rpqhka15b6jxirlnd190wpb-vala-0.38.8-devdoc...
/nix/store/zw7b45fiz2i2qsvpijamp9gzqcanx47r-vala-0.38.8
```
