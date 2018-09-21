From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apr: 1.6.3 -> 1.6.5
Date: Fri, 21 Sep 2018 01:12:33 +0000
Message-ID: <47091.c423382392@nixpkgs.nixlore.dev>
In-Reply-To: <47091@nixpkgs.nixlore.dev>
References: <47091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47091#issuecomment-423382392
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47091&attempt_id=c9379ef1-d81d-4f2e-9674-f3368dabdc54)

Attempted: apr

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/5bm44gr2x46dj3aw07hcjncmf0p9f10l-apr-1.6.5
checking for references to /build in /nix/store/5bm44gr2x46dj3aw07hcjncmf0p9f10l-apr-1.6.5...
shrinking RPATHs of ELF executables and libraries in /nix/store/g007b0svwdsw73dr13my489dmbvwdf3x-apr-1.6.5-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g007b0svwdsw73dr13my489dmbvwdf3x-apr-1.6.5-dev/lib  /nix/store/g007b0svwdsw73dr13my489dmbvwdf3x-apr-1.6.5-dev/bin
patching script interpreter paths in /nix/store/g007b0svwdsw73dr13my489dmbvwdf3x-apr-1.6.5-dev
/nix/store/g007b0svwdsw73dr13my489dmbvwdf3x-apr-1.6.5-dev/share/build/mkdir.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/g007b0svwdsw73dr13my489dmbvwdf3x-apr-1.6.5-dev/bin/apr-1-config: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/g007b0svwdsw73dr13my489dmbvwdf3x-apr-1.6.5-dev...
/nix/store/5bm44gr2x46dj3aw07hcjncmf0p9f10l-apr-1.6.5
```
