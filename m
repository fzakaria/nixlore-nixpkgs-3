From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pitivi:_0.96_=E2=86=92_0.99?=
Date: Fri, 02 Mar 2018 06:49:13 +0000
Message-ID: <36201.c369837622@nixpkgs.nixlore.dev>
In-Reply-To: <36201@nixpkgs.nixlore.dev>
References: <36201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36201#issuecomment-369837622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36201&attempt_id=16e34998-8e49-4e5c-8357-978e89105d09)

Partial log (click to expand)
```
Wrapping program /nix/store/8xq27hhmdmqk4pzcspkvc93jxpgxfkwz-pitivi-0.99/bin/pitivi
shrinking RPATHs of ELF executables and libraries in /nix/store/8xq27hhmdmqk4pzcspkvc93jxpgxfkwz-pitivi-0.99
shrinking /nix/store/8xq27hhmdmqk4pzcspkvc93jxpgxfkwz-pitivi-0.99/lib/pitivi/python/pitivi/timeline/renderer.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8xq27hhmdmqk4pzcspkvc93jxpgxfkwz-pitivi-0.99/lib  /nix/store/8xq27hhmdmqk4pzcspkvc93jxpgxfkwz-pitivi-0.99/bin
patching script interpreter paths in /nix/store/8xq27hhmdmqk4pzcspkvc93jxpgxfkwz-pitivi-0.99
/nix/store/8xq27hhmdmqk4pzcspkvc93jxpgxfkwz-pitivi-0.99/bin/.pitivi-wrapped: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/bin/python3"
checking for references to /build in /nix/store/8xq27hhmdmqk4pzcspkvc93jxpgxfkwz-pitivi-0.99...
wrapping `/nix/store/8xq27hhmdmqk4pzcspkvc93jxpgxfkwz-pitivi-0.99/bin/.pitivi-wrapped'...
/nix/store/8xq27hhmdmqk4pzcspkvc93jxpgxfkwz-pitivi-0.99
```
