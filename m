From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsl: 2.4 -> 2.5
Date: Tue, 19 Jun 2018 18:51:48 +0000
Message-ID: <42256.c398506367@nixpkgs.nixlore.dev>
In-Reply-To: <42256@nixpkgs.nixlore.dev>
References: <42256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42256#issuecomment-398506367
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42256&attempt_id=d9511c99-1d39-4213-9f0c-18500c90b1bb)

Attempted: gsl

Partial log (click to expand)
```
shrinking /nix/store/cams8w74kvh5b7bx2jykap5yh469qzap-gsl-2.5/lib/libgslcblas.so.0.0.0
shrinking /nix/store/cams8w74kvh5b7bx2jykap5yh469qzap-gsl-2.5/lib/libgsl.so.23.1.0
shrinking /nix/store/cams8w74kvh5b7bx2jykap5yh469qzap-gsl-2.5/bin/gsl-randist
shrinking /nix/store/cams8w74kvh5b7bx2jykap5yh469qzap-gsl-2.5/bin/gsl-histogram
gzipping man pages under /nix/store/cams8w74kvh5b7bx2jykap5yh469qzap-gsl-2.5/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cams8w74kvh5b7bx2jykap5yh469qzap-gsl-2.5/lib  /nix/store/cams8w74kvh5b7bx2jykap5yh469qzap-gsl-2.5/bin
patching script interpreter paths in /nix/store/cams8w74kvh5b7bx2jykap5yh469qzap-gsl-2.5
/nix/store/cams8w74kvh5b7bx2jykap5yh469qzap-gsl-2.5/bin/gsl-config: interpreter directive changed from " /bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/cams8w74kvh5b7bx2jykap5yh469qzap-gsl-2.5...
```
