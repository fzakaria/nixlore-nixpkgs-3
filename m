From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.46 -> 0.47
Date: Sat, 18 Aug 2018 17:03:48 +0000
Message-ID: <45277.c414072222@nixpkgs.nixlore.dev>
In-Reply-To: <45277@nixpkgs.nixlore.dev>
References: <45277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45277#issuecomment-414072222
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45277&attempt_id=ccdfbeb6-4b4c-4fc0-87a9-51dc19552e8a)

Attempted: hugo

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lxj1xjvzy2d2zaqrdm9alm3gxa5bxxl0-hugo-0.47-bin
shrinking /nix/store/lxj1xjvzy2d2zaqrdm9alm3gxa5bxxl0-hugo-0.47-bin/bin/hugo
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lxj1xjvzy2d2zaqrdm9alm3gxa5bxxl0-hugo-0.47-bin/bin
patching script interpreter paths in /nix/store/lxj1xjvzy2d2zaqrdm9alm3gxa5bxxl0-hugo-0.47-bin
checking for references to /build in /nix/store/lxj1xjvzy2d2zaqrdm9alm3gxa5bxxl0-hugo-0.47-bin...
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
/nix/store/lxj1xjvzy2d2zaqrdm9alm3gxa5bxxl0-hugo-0.47-bin
```
