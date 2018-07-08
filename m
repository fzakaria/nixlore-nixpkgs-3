From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] focuswriter: 1.6.13 -> 1.6.14
Date: Sun, 08 Jul 2018 08:55:57 +0000
Message-ID: <43199.c403273185@nixpkgs.nixlore.dev>
In-Reply-To: <43199@nixpkgs.nixlore.dev>
References: <43199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43199#issuecomment-403273185
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43199&attempt_id=45870d93-ed93-46b6-ac75-72fa8587d7ca)

Attempted: focuswriter

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/pf13i716n31b6i6w5p3qakykm06a30bf-focuswriter-1.6.14
shrinking /nix/store/pf13i716n31b6i6w5p3qakykm06a30bf-focuswriter-1.6.14/bin/focuswriter
gzipping man pages under /nix/store/pf13i716n31b6i6w5p3qakykm06a30bf-focuswriter-1.6.14/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pf13i716n31b6i6w5p3qakykm06a30bf-focuswriter-1.6.14/bin 
patching script interpreter paths in /nix/store/pf13i716n31b6i6w5p3qakykm06a30bf-focuswriter-1.6.14
checking for references to /tmp/nix-build-focuswriter-1.6.14.drv-0 in /nix/store/pf13i716n31b6i6w5p3qakykm06a30bf-focuswriter-1.6.14...
postPatchMkspecs
postPatchMkspecs
/nix/store/pf13i716n31b6i6w5p3qakykm06a30bf-focuswriter-1.6.14
```
