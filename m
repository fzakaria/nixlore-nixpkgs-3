From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxSVG: 1.5.14 -> 1.5.15
Date: Thu, 20 Sep 2018 09:17:48 +0000
Message-ID: <46944.c423107393@nixpkgs.nixlore.dev>
In-Reply-To: <46944@nixpkgs.nixlore.dev>
References: <46944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46944#issuecomment-423107393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46944&attempt_id=55f32a0d-1deb-4e84-950f-0b4da1bcf3d6)

Attempted: wxSVG

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m7cx7m5lzfcbx8qhqisw9ar5jxwmap70-wxSVG-1.5.15
shrinking /nix/store/m7cx7m5lzfcbx8qhqisw9ar5jxwmap70-wxSVG-1.5.15/bin/svgview
shrinking /nix/store/m7cx7m5lzfcbx8qhqisw9ar5jxwmap70-wxSVG-1.5.15/lib/libwxsvg.so.3.11.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m7cx7m5lzfcbx8qhqisw9ar5jxwmap70-wxSVG-1.5.15/lib  /nix/store/m7cx7m5lzfcbx8qhqisw9ar5jxwmap70-wxSVG-1.5.15/bin
patching script interpreter paths in /nix/store/m7cx7m5lzfcbx8qhqisw9ar5jxwmap70-wxSVG-1.5.15
checking for references to /build in /nix/store/m7cx7m5lzfcbx8qhqisw9ar5jxwmap70-wxSVG-1.5.15...
/nix/store/m7cx7m5lzfcbx8qhqisw9ar5jxwmap70-wxSVG-1.5.15
```
