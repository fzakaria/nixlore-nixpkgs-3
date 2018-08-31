From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: 1.15.0 -> 1.16.0
Date: Fri, 31 Aug 2018 08:40:33 +0000
Message-ID: <45795.c417595638@nixpkgs.nixlore.dev>
In-Reply-To: <45795@nixpkgs.nixlore.dev>
References: <45795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45795#issuecomment-417595638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45795&attempt_id=9b2771f7-4d9f-490e-a21e-5e1772fe97f1)

Attempted: weston, sway

Partial log (click to expand)
```
shrinking /nix/store/kjh81sbaq9nnlynglkl5dysc1wczmzl2-weston-4.0.0/bin/weston
shrinking /nix/store/kjh81sbaq9nnlynglkl5dysc1wczmzl2-weston-4.0.0/bin/weston-info
shrinking /nix/store/kjh81sbaq9nnlynglkl5dysc1wczmzl2-weston-4.0.0/bin/wcap-decode
gzipping man pages under /nix/store/kjh81sbaq9nnlynglkl5dysc1wczmzl2-weston-4.0.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kjh81sbaq9nnlynglkl5dysc1wczmzl2-weston-4.0.0/lib  /nix/store/kjh81sbaq9nnlynglkl5dysc1wczmzl2-weston-4.0.0/libexec  /nix/store/kjh81sbaq9nnlynglkl5dysc1wczmzl2-weston-4.0.0/bin
patching script interpreter paths in /nix/store/kjh81sbaq9nnlynglkl5dysc1wczmzl2-weston-4.0.0
checking for references to /build in /nix/store/kjh81sbaq9nnlynglkl5dysc1wczmzl2-weston-4.0.0...
/nix/store/kjh81sbaq9nnlynglkl5dysc1wczmzl2-weston-4.0.0
/nix/store/rqa0s8z7a91qlpm6p7a704w6an1dschr-sway-0.15.2
```
