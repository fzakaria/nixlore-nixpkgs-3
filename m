From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Emacs `site-lisp` subdirectory support
Date: Mon, 29 Jan 2018 09:49:48 +0000
Message-ID: <33416.r92139831@nixpkgs.nixlore.dev>
In-Reply-To: <33416@nixpkgs.nixlore.dev>
References: <33416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33416#pullrequestreview-92139831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.33416)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c6f54abciia8sjkj971ycwnma6vy587n-mu-0.9.18
shrinking /nix/store/c6f54abciia8sjkj971ycwnma6vy587n-mu-0.9.18/bin/mu
gzipping man pages under /nix/store/c6f54abciia8sjkj971ycwnma6vy587n-mu-0.9.18/share/man/
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c6f54abciia8sjkj971ycwnma6vy587n-mu-0.9.18/bin 
patching script interpreter paths in /nix/store/c6f54abciia8sjkj971ycwnma6vy587n-mu-0.9.18
checking for references to /tmp/nix-build-mu-0.9.18.drv-0 in /nix/store/c6f54abciia8sjkj971ycwnma6vy587n-mu-0.9.18...
/nix/store/0gz8myysca2nf45cvymf085f2bfp9lq2-emacs-25.3
/nix/store/c6f54abciia8sjkj971ycwnma6vy587n-mu-0.9.18
```
