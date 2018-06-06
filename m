From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libedit: 20170329-3.1 -> 20180525-3.1
Date: Wed, 06 Jun 2018 08:50:39 +0000
Message-ID: <41550.c394993382@nixpkgs.nixlore.dev>
In-Reply-To: <41550@nixpkgs.nixlore.dev>
References: <41550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41550#issuecomment-394993382
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41550&attempt_id=abd3e80b-fc81-4024-ba7c-7471d9c30986)

Attempted: libedit

Partial log (click to expand)
```
post-installation fixup
Patching '/nix/store/kkf4dzk4lc4c21g980xdzi7g3a1zv4fc-libedit-20180525-3.1-dev/lib/pkgconfig/libedit.pc' includedir to output /nix/store/kkf4dzk4lc4c21g980xdzi7g3a1zv4fc-libedit-20180525-3.1-dev
gzipping man pages under /nix/store/pv6rvhgmj77zyq1r64v3q1jrj5w2nqlk-libedit-20180525-3.1/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pv6rvhgmj77zyq1r64v3q1jrj5w2nqlk-libedit-20180525-3.1/lib
patching script interpreter paths in /nix/store/pv6rvhgmj77zyq1r64v3q1jrj5w2nqlk-libedit-20180525-3.1
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kkf4dzk4lc4c21g980xdzi7g3a1zv4fc-libedit-20180525-3.1-dev/lib
patching script interpreter paths in /nix/store/kkf4dzk4lc4c21g980xdzi7g3a1zv4fc-libedit-20180525-3.1-dev
/nix/store/pv6rvhgmj77zyq1r64v3q1jrj5w2nqlk-libedit-20180525-3.1
```
