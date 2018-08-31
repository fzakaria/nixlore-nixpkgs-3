From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbreader: 0.99.4 -> 0.99.6, switch to fetchFromGitHub, add more build options
Date: Fri, 31 Aug 2018 04:26:25 +0000
Message-ID: <45840.c417548991@nixpkgs.nixlore.dev>
In-Reply-To: <45840@nixpkgs.nixlore.dev>
References: <45840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45840#issuecomment-417548991
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45840&attempt_id=5a224f57-aac4-421d-a616-308fd5a90192)

Attempted: fbreader

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/9kwp5q2kmzn1y0kbs551pf7xsldwnmyb-fbreader-qt4-0.99.6
shrinking /nix/store/9kwp5q2kmzn1y0kbs551pf7xsldwnmyb-fbreader-qt4-0.99.6/bin/FBReader
shrinking /nix/store/9kwp5q2kmzn1y0kbs551pf7xsldwnmyb-fbreader-qt4-0.99.6/lib/zlibrary/ui/zlui-qt4.so
shrinking /nix/store/9kwp5q2kmzn1y0kbs551pf7xsldwnmyb-fbreader-qt4-0.99.6/lib/libzltext.so.0.14.0
shrinking /nix/store/9kwp5q2kmzn1y0kbs551pf7xsldwnmyb-fbreader-qt4-0.99.6/lib/libzlcore.so.0.14.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9kwp5q2kmzn1y0kbs551pf7xsldwnmyb-fbreader-qt4-0.99.6/lib  /nix/store/9kwp5q2kmzn1y0kbs551pf7xsldwnmyb-fbreader-qt4-0.99.6/bin
patching script interpreter paths in /nix/store/9kwp5q2kmzn1y0kbs551pf7xsldwnmyb-fbreader-qt4-0.99.6
checking for references to /build in /nix/store/9kwp5q2kmzn1y0kbs551pf7xsldwnmyb-fbreader-qt4-0.99.6...
/nix/store/9kwp5q2kmzn1y0kbs551pf7xsldwnmyb-fbreader-qt4-0.99.6
```
