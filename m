From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browserpass: 2.0.17 -> 2.0.18
Date: Sat, 31 Mar 2018 15:41:53 +0000
Message-ID: <38180.c377701934@nixpkgs.nixlore.dev>
In-Reply-To: <38180@nixpkgs.nixlore.dev>
References: <38180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38180#issuecomment-377701934
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38180&attempt_id=a863d79b-a716-4d1a-ad3d-3ad24166126c)

Attempted: browserpass

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ang321bgwwy3df4jcdy8jillh2x9mn5i-browserpass-2.0.18-bin/lib  /nix/store/ang321bgwwy3df4jcdy8jillh2x9mn5i-browserpass-2.0.18-bin/bin
patching script interpreter paths in /nix/store/ang321bgwwy3df4jcdy8jillh2x9mn5i-browserpass-2.0.18-bin
checking for references to /build in /nix/store/ang321bgwwy3df4jcdy8jillh2x9mn5i-browserpass-2.0.18-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/9h0k881vggj92yfm3kjj4y5lihv4rvxc-browserpass-2.0.18
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/9h0k881vggj92yfm3kjj4y5lihv4rvxc-browserpass-2.0.18
/nix/store/9h0k881vggj92yfm3kjj4y5lihv4rvxc-browserpass-2.0.18/share/go/src/github.com/dannyvankooten/browserpass/install.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/9h0k881vggj92yfm3kjj4y5lihv4rvxc-browserpass-2.0.18...
/nix/store/ang321bgwwy3df4jcdy8jillh2x9mn5i-browserpass-2.0.18-bin
```
