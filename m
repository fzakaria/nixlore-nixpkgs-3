From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv: 0.27.2 -> 0.28.2
Date: Thu, 10 May 2018 15:34:25 +0000
Message-ID: <40289.c388090881@nixpkgs.nixlore.dev>
In-Reply-To: <40289@nixpkgs.nixlore.dev>
References: <40289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40289#issuecomment-388090881
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40289&attempt_id=a2a3c0bd-719c-4140-b7b3-d432fbbc096e)

Attempted: ffmpeg_4, mpv

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/4hxwdgzc9iszqrdx7j39y3xv5m6r5cjw-mpv-0.28.2
shrinking /nix/store/4hxwdgzc9iszqrdx7j39y3xv5m6r5cjw-mpv-0.28.2/lib/libmpv.so.1.26.0
shrinking /nix/store/4hxwdgzc9iszqrdx7j39y3xv5m6r5cjw-mpv-0.28.2/bin/.mpv-wrapped
gzipping man pages under /nix/store/4hxwdgzc9iszqrdx7j39y3xv5m6r5cjw-mpv-0.28.2/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4hxwdgzc9iszqrdx7j39y3xv5m6r5cjw-mpv-0.28.2/lib  /nix/store/4hxwdgzc9iszqrdx7j39y3xv5m6r5cjw-mpv-0.28.2/bin
patching script interpreter paths in /nix/store/4hxwdgzc9iszqrdx7j39y3xv5m6r5cjw-mpv-0.28.2
checking for references to /build in /nix/store/4hxwdgzc9iszqrdx7j39y3xv5m6r5cjw-mpv-0.28.2...
/nix/store/b7y5ik12wfkl5gkdhy2ynx2rwpj9zxhg-ffmpeg-4.0-bin
/nix/store/4hxwdgzc9iszqrdx7j39y3xv5m6r5cjw-mpv-0.28.2
```
