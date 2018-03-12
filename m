From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librime: 1.2.9 -> 1.3.0
Date: Mon, 12 Mar 2018 02:15:24 +0000
Message-ID: <36808.c372175160@nixpkgs.nixlore.dev>
In-Reply-To: <36808@nixpkgs.nixlore.dev>
References: <36808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36808#issuecomment-372175160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36808&attempt_id=ed6d91cc-50ca-4d2e-bf35-1f464708871b)

Attempted: librime

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ph5adpk2gvk4p25zpqnf9mq8idmh7yyx-librime-1.3.0
shrinking /nix/store/ph5adpk2gvk4p25zpqnf9mq8idmh7yyx-librime-1.3.0/bin/rime_deployer
shrinking /nix/store/ph5adpk2gvk4p25zpqnf9mq8idmh7yyx-librime-1.3.0/bin/rime_dict_manager
shrinking /nix/store/ph5adpk2gvk4p25zpqnf9mq8idmh7yyx-librime-1.3.0/lib/librime.so.1.3.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ph5adpk2gvk4p25zpqnf9mq8idmh7yyx-librime-1.3.0/lib  /nix/store/ph5adpk2gvk4p25zpqnf9mq8idmh7yyx-librime-1.3.0/bin
patching script interpreter paths in /nix/store/ph5adpk2gvk4p25zpqnf9mq8idmh7yyx-librime-1.3.0
checking for references to /build in /nix/store/ph5adpk2gvk4p25zpqnf9mq8idmh7yyx-librime-1.3.0...
/nix/store/ph5adpk2gvk4p25zpqnf9mq8idmh7yyx-librime-1.3.0
```
