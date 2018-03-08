From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glpk: 4.64 -> 4.65
Date: Thu, 08 Mar 2018 18:40:39 +0000
Message-ID: <36549.c371582288@nixpkgs.nixlore.dev>
In-Reply-To: <36549@nixpkgs.nixlore.dev>
References: <36549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36549#issuecomment-371582288
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36549&attempt_id=0f8687a6-cf9b-4758-95ed-2b888aff91f7)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/glpk-4.65'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/90hk95arjc6dw4vkja15nrm9afj00k3y-glpk-4.65
shrinking /nix/store/90hk95arjc6dw4vkja15nrm9afj00k3y-glpk-4.65/bin/glpsol
shrinking /nix/store/90hk95arjc6dw4vkja15nrm9afj00k3y-glpk-4.65/lib/libglpk.so.40.3.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/90hk95arjc6dw4vkja15nrm9afj00k3y-glpk-4.65/lib  /nix/store/90hk95arjc6dw4vkja15nrm9afj00k3y-glpk-4.65/bin
patching script interpreter paths in /nix/store/90hk95arjc6dw4vkja15nrm9afj00k3y-glpk-4.65
checking for references to /build in /nix/store/90hk95arjc6dw4vkja15nrm9afj00k3y-glpk-4.65...
/nix/store/90hk95arjc6dw4vkja15nrm9afj00k3y-glpk-4.65
```
