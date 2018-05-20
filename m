From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slib: 3b2 -> 3b5
Date: Sun, 20 May 2018 01:36:12 +0000
Message-ID: <40769.c390451255@nixpkgs.nixlore.dev>
In-Reply-To: <40769@nixpkgs.nixlore.dev>
References: <40769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40769#issuecomment-390451255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40769&attempt_id=9fa6c8e6-7c53-4f27-a4c8-bbdf504af097)

Attempted: slibGuile

Partial log (click to expand)
```
/bin/sh: line 0: type: mzscheme: not found
if type scheme48; then make install48; fi
/bin/sh: line 0: type: scheme48: not found
post-installation fixup
gzipping man pages under /nix/store/67m3vrq3r0m0icxazimk04dyikbq15kh-slib-3b5/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/67m3vrq3r0m0icxazimk04dyikbq15kh-slib-3b5/lib  /nix/store/67m3vrq3r0m0icxazimk04dyikbq15kh-slib-3b5/bin
patching script interpreter paths in /nix/store/67m3vrq3r0m0icxazimk04dyikbq15kh-slib-3b5
/nix/store/67m3vrq3r0m0icxazimk04dyikbq15kh-slib-3b5/bin/slib: interpreter directive changed from " /bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/67m3vrq3r0m0icxazimk04dyikbq15kh-slib-3b5
```
