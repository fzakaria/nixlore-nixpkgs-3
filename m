From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sakura: 3.4.0 -> 3.5.0
Date: Wed, 28 Feb 2018 17:48:48 +0000
Message-ID: <36008.c369323073@nixpkgs.nixlore.dev>
In-Reply-To: <36008@nixpkgs.nixlore.dev>
References: <36008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36008#issuecomment-369323073
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36008&attempt_id=d845c960-91d9-4589-af35-60889d4c9b17)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ldk4icwr1mpd1ki6455jlaslkpnxyx17-sakura-3.5.0
shrinking /nix/store/ldk4icwr1mpd1ki6455jlaslkpnxyx17-sakura-3.5.0/bin/.sakura-wrapped
gzipping man pages under /nix/store/ldk4icwr1mpd1ki6455jlaslkpnxyx17-sakura-3.5.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ldk4icwr1mpd1ki6455jlaslkpnxyx17-sakura-3.5.0/bin
patching script interpreter paths in /nix/store/ldk4icwr1mpd1ki6455jlaslkpnxyx17-sakura-3.5.0
checking for references to /build in /nix/store/ldk4icwr1mpd1ki6455jlaslkpnxyx17-sakura-3.5.0...
/nix/store/ldk4icwr1mpd1ki6455jlaslkpnxyx17-sakura-3.5.0
```
