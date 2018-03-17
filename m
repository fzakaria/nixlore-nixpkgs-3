From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weston: 3.0.0 -> 3.0.91
Date: Sat, 17 Mar 2018 17:15:50 +0000
Message-ID: <37245.c373936913@nixpkgs.nixlore.dev>
In-Reply-To: <37245@nixpkgs.nixlore.dev>
References: <37245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37245#issuecomment-373936913
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37245&attempt_id=fa5e9e76-1ce3-4a71-9941-ad4ccbe774c2)

Attempted: weston

Partial log (click to expand)
```
shrinking /nix/store/yrw1xlwj1c89zhlcmwaq17cqfz7h05x2-weston-3.0.91/libexec/weston-keyboard
shrinking /nix/store/yrw1xlwj1c89zhlcmwaq17cqfz7h05x2-weston-3.0.91/libexec/weston-simple-im
shrinking /nix/store/yrw1xlwj1c89zhlcmwaq17cqfz7h05x2-weston-3.0.91/libexec/weston-ivi-shell-user-interface
shrinking /nix/store/yrw1xlwj1c89zhlcmwaq17cqfz7h05x2-weston-3.0.91/libexec/weston-screenshooter
gzipping man pages under /nix/store/yrw1xlwj1c89zhlcmwaq17cqfz7h05x2-weston-3.0.91/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yrw1xlwj1c89zhlcmwaq17cqfz7h05x2-weston-3.0.91/lib  /nix/store/yrw1xlwj1c89zhlcmwaq17cqfz7h05x2-weston-3.0.91/libexec  /nix/store/yrw1xlwj1c89zhlcmwaq17cqfz7h05x2-weston-3.0.91/bin
patching script interpreter paths in /nix/store/yrw1xlwj1c89zhlcmwaq17cqfz7h05x2-weston-3.0.91
checking for references to /build in /nix/store/yrw1xlwj1c89zhlcmwaq17cqfz7h05x2-weston-3.0.91...
/nix/store/yrw1xlwj1c89zhlcmwaq17cqfz7h05x2-weston-3.0.91
```
