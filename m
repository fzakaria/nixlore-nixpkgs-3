From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: 3.4.3 -> 3.4.4 (bugfix)
Date: Wed, 01 Aug 2018 12:54:09 +0000
Message-ID: <44267.c409564406@nixpkgs.nixlore.dev>
In-Reply-To: <44267@nixpkgs.nixlore.dev>
References: <44267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44267#issuecomment-409564406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44267&attempt_id=4c8b65fc-580f-4f7a-8c77-83ad1d62851c)

Attempted: ffmpeg

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/16iq25hh8wq96vm4w6mcn20c4pi2v4mw-ffmpeg-3.4.4-man
gzipping man pages under /nix/store/16iq25hh8wq96vm4w6mcn20c4pi2v4mw-ffmpeg-3.4.4-man/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/16iq25hh8wq96vm4w6mcn20c4pi2v4mw-ffmpeg-3.4.4-man
checking for references to /build in /nix/store/16iq25hh8wq96vm4w6mcn20c4pi2v4mw-ffmpeg-3.4.4-man...
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
Moving /nix/store/q9fpfyn4l4dx30mnl75ncacfh3gqh25n-ffmpeg-3.4.4/bin to /nix/store/n5spjhvyfcdyiwghpwsjzzyqlxmlgn3f-ffmpeg-3.4.4-bin/bin
rmdir: failed to remove '/nix/store/q9fpfyn4l4dx30mnl75ncacfh3gqh25n-ffmpeg-3.4.4': Directory not empty
Moving /nix/store/q9fpfyn4l4dx30mnl75ncacfh3gqh25n-ffmpeg-3.4.4/share/ffmpeg/examples to /nix/store/y014yrqcwh3yrxwbndqq2h84gqzy5l53-ffmpeg-3.4.4-doc/share/ffmpeg/examples
rmdir: failed to remove '/nix/store/q9fpfyn4l4dx30mnl75ncacfh3gqh25n-ffmpeg-3.4.4/share/ffmpeg': Directory not empty
```
