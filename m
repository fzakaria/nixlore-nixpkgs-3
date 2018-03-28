From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbake: 2.5.1 -> 2.6.0
Date: Wed, 28 Mar 2018 12:59:29 +0000
Message-ID: <37997.c376877365@nixpkgs.nixlore.dev>
In-Reply-To: <37997@nixpkgs.nixlore.dev>
References: <37997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37997#issuecomment-376877365
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37997&attempt_id=42ba528c-e5b6-4272-b2d6-d17c0e207ead)

Attempted: jbake

Partial log (click to expand)
```
'lib/logging' -> '/nix/store/jhngn0hv7akkcirw96w4yzclwn1kwnq6-jbake-2.6.0/lib/logging'
'lib/logging/logback.xml' -> '/nix/store/jhngn0hv7akkcirw96w4yzclwn1kwnq6-jbake-2.6.0/lib/logging/logback.xml'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jhngn0hv7akkcirw96w4yzclwn1kwnq6-jbake-2.6.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jhngn0hv7akkcirw96w4yzclwn1kwnq6-jbake-2.6.0/lib  /nix/store/jhngn0hv7akkcirw96w4yzclwn1kwnq6-jbake-2.6.0/bin
patching script interpreter paths in /nix/store/jhngn0hv7akkcirw96w4yzclwn1kwnq6-jbake-2.6.0
/nix/store/jhngn0hv7akkcirw96w4yzclwn1kwnq6-jbake-2.6.0/bin/jbake: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/jhngn0hv7akkcirw96w4yzclwn1kwnq6-jbake-2.6.0...
/nix/store/jhngn0hv7akkcirw96w4yzclwn1kwnq6-jbake-2.6.0
```
