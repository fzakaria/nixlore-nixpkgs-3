From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv: 0.27.2 -> 0.28.2
Date: Thu, 10 May 2018 15:26:14 +0000
Message-ID: <40289.c388088255@nixpkgs.nixlore.dev>
In-Reply-To: <40289@nixpkgs.nixlore.dev>
References: <40289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40289#issuecomment-388088255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40289&attempt_id=2df72811-f626-4e29-bb59-56b0154e86ff)

Attempted: ffmpeg_4, mpv

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/4ab37azw1nmkciawdg38s8hhdf7zmy09-mpv-0.28.2
shrinking /nix/store/4ab37azw1nmkciawdg38s8hhdf7zmy09-mpv-0.28.2/bin/.mpv-wrapped
shrinking /nix/store/4ab37azw1nmkciawdg38s8hhdf7zmy09-mpv-0.28.2/lib/libmpv.so.1.26.0
gzipping man pages under /nix/store/4ab37azw1nmkciawdg38s8hhdf7zmy09-mpv-0.28.2/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4ab37azw1nmkciawdg38s8hhdf7zmy09-mpv-0.28.2/lib  /nix/store/4ab37azw1nmkciawdg38s8hhdf7zmy09-mpv-0.28.2/bin
patching script interpreter paths in /nix/store/4ab37azw1nmkciawdg38s8hhdf7zmy09-mpv-0.28.2
checking for references to /build in /nix/store/4ab37azw1nmkciawdg38s8hhdf7zmy09-mpv-0.28.2...
/nix/store/8p208rpgdf4g52n2l58fmqsa8ijn29ix-ffmpeg-4.0-bin
/nix/store/4ab37azw1nmkciawdg38s8hhdf7zmy09-mpv-0.28.2
```
