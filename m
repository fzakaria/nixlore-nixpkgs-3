From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.js_of_ocaml: 3.2.0 -> 3.2.1
Date: Tue, 18 Sep 2018 16:07:14 +0000
Message-ID: <46263.c422453612@nixpkgs.nixlore.dev>
In-Reply-To: <46263@nixpkgs.nixlore.dev>
References: <46263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46263#issuecomment-422453612
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46263&attempt_id=f4fc3876-9f14-447d-9eeb-2aa645c4aa3b)

Attempted: jackline, eff, stog

Partial log (click to expand)
```
moving /nix/store/29jyfqyf6qrjfb82dwk0k44nijgw976z-jackline-2017-12-24/doc to /nix/store/29jyfqyf6qrjfb82dwk0k44nijgw976z-jackline-2017-12-24/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/29jyfqyf6qrjfb82dwk0k44nijgw976z-jackline-2017-12-24
shrinking /nix/store/29jyfqyf6qrjfb82dwk0k44nijgw976z-jackline-2017-12-24/bin/jackline
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/29jyfqyf6qrjfb82dwk0k44nijgw976z-jackline-2017-12-24/lib  /nix/store/29jyfqyf6qrjfb82dwk0k44nijgw976z-jackline-2017-12-24/bin
patching script interpreter paths in /nix/store/29jyfqyf6qrjfb82dwk0k44nijgw976z-jackline-2017-12-24
checking for references to /build in /nix/store/29jyfqyf6qrjfb82dwk0k44nijgw976z-jackline-2017-12-24...
/nix/store/29jyfqyf6qrjfb82dwk0k44nijgw976z-jackline-2017-12-24
/nix/store/1ams22666jzxjh0j386wv6qmc27p1lq4-eff-5.0
/nix/store/jzfwhvrna8xf3nqb1kqxbzms4bllsdkh-stog-0.18.0
```
