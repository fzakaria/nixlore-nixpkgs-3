From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphinEmuMaster: 2018-07-02 -> 2018-07-22
Date: Sun, 29 Jul 2018 19:25:34 +0000
Message-ID: <44072.c408699735@nixpkgs.nixlore.dev>
In-Reply-To: <44072@nixpkgs.nixlore.dev>
References: <44072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44072#issuecomment-408699735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44072&attempt_id=7a24e6fc-1bea-4b6c-92d3-f75dab0824bb)

Attempted: dolphinEmuMaster

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q72ffrc55vcj2vhy7ap9dyj086h4dnl4-dolphin-emu-2018-07-22
shrinking /nix/store/q72ffrc55vcj2vhy7ap9dyj086h4dnl4-dolphin-emu-2018-07-22/bin/.dolphin-emu-wrapped
shrinking /nix/store/q72ffrc55vcj2vhy7ap9dyj086h4dnl4-dolphin-emu-2018-07-22/bin/.dolphin-emu-nogui-wrapped
gzipping man pages under /nix/store/q72ffrc55vcj2vhy7ap9dyj086h4dnl4-dolphin-emu-2018-07-22/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q72ffrc55vcj2vhy7ap9dyj086h4dnl4-dolphin-emu-2018-07-22/lib  /nix/store/q72ffrc55vcj2vhy7ap9dyj086h4dnl4-dolphin-emu-2018-07-22/bin
patching script interpreter paths in /nix/store/q72ffrc55vcj2vhy7ap9dyj086h4dnl4-dolphin-emu-2018-07-22
checking for references to /build in /nix/store/q72ffrc55vcj2vhy7ap9dyj086h4dnl4-dolphin-emu-2018-07-22...
postPatchMkspecs
```
