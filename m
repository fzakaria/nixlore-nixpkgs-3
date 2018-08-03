From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: Fix mpv 0.29.0 on macOS and disable OpenAL
Date: Fri, 03 Aug 2018 05:39:14 +0000
Message-ID: <44368.c410149970@nixpkgs.nixlore.dev>
In-Reply-To: <44368@nixpkgs.nixlore.dev>
References: <44368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44368#issuecomment-410149970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44368&attempt_id=e72945bb-db22-4dec-9eea-8b50134c15c4)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0d4znb2f8ff63l9a0kabqh9548qfackm-mpv-0.29.0
shrinking /nix/store/0d4znb2f8ff63l9a0kabqh9548qfackm-mpv-0.29.0/bin/.mpv-wrapped
shrinking /nix/store/0d4znb2f8ff63l9a0kabqh9548qfackm-mpv-0.29.0/lib/libmpv.so.1.101.0
gzipping man pages under /nix/store/0d4znb2f8ff63l9a0kabqh9548qfackm-mpv-0.29.0/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0d4znb2f8ff63l9a0kabqh9548qfackm-mpv-0.29.0/lib  /nix/store/0d4znb2f8ff63l9a0kabqh9548qfackm-mpv-0.29.0/bin
patching script interpreter paths in /nix/store/0d4znb2f8ff63l9a0kabqh9548qfackm-mpv-0.29.0
checking for references to /build in /nix/store/0d4znb2f8ff63l9a0kabqh9548qfackm-mpv-0.29.0...
/nix/store/0d4znb2f8ff63l9a0kabqh9548qfackm-mpv-0.29.0
```
