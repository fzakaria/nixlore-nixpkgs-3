From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: Add openal support
Date: Sun, 25 Mar 2018 09:27:55 +0000
Message-ID: <37745.c375956886@nixpkgs.nixlore.dev>
In-Reply-To: <37745@nixpkgs.nixlore.dev>
References: <37745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37745#issuecomment-375956886
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37745&attempt_id=783d0924-dde8-49b6-8161-162728e9131b)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b8jsgzk7n95635c5wxncmcxkjnha8c8w-mpv-0.27.2
shrinking /nix/store/b8jsgzk7n95635c5wxncmcxkjnha8c8w-mpv-0.27.2/bin/.mpv-wrapped
shrinking /nix/store/b8jsgzk7n95635c5wxncmcxkjnha8c8w-mpv-0.27.2/lib/libmpv.so.1.25.0
gzipping man pages under /nix/store/b8jsgzk7n95635c5wxncmcxkjnha8c8w-mpv-0.27.2/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b8jsgzk7n95635c5wxncmcxkjnha8c8w-mpv-0.27.2/lib  /nix/store/b8jsgzk7n95635c5wxncmcxkjnha8c8w-mpv-0.27.2/bin
patching script interpreter paths in /nix/store/b8jsgzk7n95635c5wxncmcxkjnha8c8w-mpv-0.27.2
checking for references to /tmp/nix-build-mpv-0.27.2.drv-0 in /nix/store/b8jsgzk7n95635c5wxncmcxkjnha8c8w-mpv-0.27.2...
/nix/store/b8jsgzk7n95635c5wxncmcxkjnha8c8w-mpv-0.27.2
```
