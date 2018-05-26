From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urn: init at 0.7.1
Date: Sat, 26 May 2018 14:34:02 +0000
Message-ID: <40611.c392265351@nixpkgs.nixlore.dev>
In-Reply-To: <40611@nixpkgs.nixlore.dev>
References: <40611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40611#issuecomment-392265351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40611&attempt_id=6e327bac-52c5-4551-bbb9-cb1ce8627fdb)

Attempted: urn

Partial log (click to expand)
```
lua bin/urn.lua urn/cli.lisp -o bin/urn.lua -O2 --plugin plugins/fold-defgeneric.lisp --plugin plugins/fold-bool.lisp --shebang --chmod
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/na902n36l7jspxsxlib4hm16r3lvpvvh-urn-0.7.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/na902n36l7jspxsxlib4hm16r3lvpvvh-urn-0.7.1/lib  /nix/store/na902n36l7jspxsxlib4hm16r3lvpvvh-urn-0.7.1/bin
patching script interpreter paths in /nix/store/na902n36l7jspxsxlib4hm16r3lvpvvh-urn-0.7.1
/nix/store/na902n36l7jspxsxlib4hm16r3lvpvvh-urn-0.7.1/bin/.urn-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/yj9cskc9va1ab57rw1qdl33hm4ppggc8-urn-rt-0.7.1/bin/lua"
checking for references to /build in /nix/store/na902n36l7jspxsxlib4hm16r3lvpvvh-urn-0.7.1...
/nix/store/na902n36l7jspxsxlib4hm16r3lvpvvh-urn-0.7.1
```
