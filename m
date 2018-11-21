From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpart: 1.0.0 -> 1.1.0
Date: Wed, 21 Nov 2018 22:33:46 +0000
Message-ID: <50894.c440831938@nixpkgs.nixlore.dev>
In-Reply-To: <50894@nixpkgs.nixlore.dev>
References: <50894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50894#issuecomment-440831938
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50894&attempt_id=3697a309-d664-434f-a6a8-55216bdffff0)

Attempted: fpart

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fp12ys59dgbrj84npsmvfmm09nqrf120-fpart-1.1.0
shrinking /nix/store/fp12ys59dgbrj84npsmvfmm09nqrf120-fpart-1.1.0/bin/fpart
gzipping man pages under /nix/store/fp12ys59dgbrj84npsmvfmm09nqrf120-fpart-1.1.0/share/man/
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fp12ys59dgbrj84npsmvfmm09nqrf120-fpart-1.1.0/bin
patching script interpreter paths in /nix/store/fp12ys59dgbrj84npsmvfmm09nqrf120-fpart-1.1.0
/nix/store/fp12ys59dgbrj84npsmvfmm09nqrf120-fpart-1.1.0/bin/fpsync: interpreter directive changed from "/bin/sh" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/fp12ys59dgbrj84npsmvfmm09nqrf120-fpart-1.1.0...
/nix/store/fp12ys59dgbrj84npsmvfmm09nqrf120-fpart-1.1.0
```
