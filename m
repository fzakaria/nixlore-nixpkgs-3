From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avldrums-lv2: init at 0.3.0
Date: Thu, 01 Nov 2018 18:52:48 +0000
Message-ID: <48896.c435146971@nixpkgs.nixlore.dev>
In-Reply-To: <48896@nixpkgs.nixlore.dev>
References: <48896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48896#issuecomment-435146971
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48896&attempt_id=0a9ec1b5-ac65-433e-b852-d28e08d7ded1)

Attempted: avldrums-lv2

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xxaxh4wyb9yzxjzbkw2lngqnyvklaqkb-avldrums.lv2-0.3.0
shrinking /nix/store/xxaxh4wyb9yzxjzbkw2lngqnyvklaqkb-avldrums.lv2-0.3.0/lib/lv2/avldrums.lv2/avldrumsUI_gl.so
shrinking /nix/store/xxaxh4wyb9yzxjzbkw2lngqnyvklaqkb-avldrums.lv2-0.3.0/lib/lv2/avldrums.lv2/avldrums.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xxaxh4wyb9yzxjzbkw2lngqnyvklaqkb-avldrums.lv2-0.3.0/lib
patching script interpreter paths in /nix/store/xxaxh4wyb9yzxjzbkw2lngqnyvklaqkb-avldrums.lv2-0.3.0
checking for references to /build in /nix/store/xxaxh4wyb9yzxjzbkw2lngqnyvklaqkb-avldrums.lv2-0.3.0...
/nix/store/xxaxh4wyb9yzxjzbkw2lngqnyvklaqkb-avldrums.lv2-0.3.0
```
