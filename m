From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkspell3: add missing isocodes dep
Date: Wed, 21 Mar 2018 15:40:00 +0000
Message-ID: <37576.c374983560@nixpkgs.nixlore.dev>
In-Reply-To: <37576@nixpkgs.nixlore.dev>
References: <37576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37576#issuecomment-374983560
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37576&attempt_id=c300414a-139d-4c83-be10-49067a802f91)

Attempted: gtkspell3

Partial log (click to expand)
```
post-installation fixup
Removing /nix/store/d8rm2pw8v014mwymf983qzhfxj1rlfrq-gtkspell-3.0.9/share/gtk-doc
rmdir: failed to remove '/nix/store/d8rm2pw8v014mwymf983qzhfxj1rlfrq-gtkspell-3.0.9/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/d8rm2pw8v014mwymf983qzhfxj1rlfrq-gtkspell-3.0.9
shrinking /nix/store/d8rm2pw8v014mwymf983qzhfxj1rlfrq-gtkspell-3.0.9/lib/libgtkspell3-3.so.0.2.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d8rm2pw8v014mwymf983qzhfxj1rlfrq-gtkspell-3.0.9/lib
patching script interpreter paths in /nix/store/d8rm2pw8v014mwymf983qzhfxj1rlfrq-gtkspell-3.0.9
checking for references to /build in /nix/store/d8rm2pw8v014mwymf983qzhfxj1rlfrq-gtkspell-3.0.9...
/nix/store/d8rm2pw8v014mwymf983qzhfxj1rlfrq-gtkspell-3.0.9
```
