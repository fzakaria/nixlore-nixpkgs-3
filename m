From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Upstream sessions
Date: Wed, 01 Aug 2018 13:24:02 +0000
Message-ID: <43992.c409573008@nixpkgs.nixlore.dev>
In-Reply-To: <43992@nixpkgs.nixlore.dev>
References: <43992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43992#issuecomment-409573008
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43992&attempt_id=da6c66a1-cb0d-4633-bd9b-e3a227bcd577)

Attempted: gnome3.gdm, gnome3.gnome-session, gnome3.gpaste

Partial log (click to expand)
```
shrinking /nix/store/xq2xmxkqa9cwyrfs9spf9a5q4l5g3srq-gpaste-3.28.2/bin/.gpaste-client-wrapped
shrinking /nix/store/xq2xmxkqa9cwyrfs9spf9a5q4l5g3srq-gpaste-3.28.2/lib/libgpaste.so.11.0.1
gzipping man pages under /nix/store/xq2xmxkqa9cwyrfs9spf9a5q4l5g3srq-gpaste-3.28.2/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xq2xmxkqa9cwyrfs9spf9a5q4l5g3srq-gpaste-3.28.2/lib  /nix/store/xq2xmxkqa9cwyrfs9spf9a5q4l5g3srq-gpaste-3.28.2/libexec  /nix/store/xq2xmxkqa9cwyrfs9spf9a5q4l5g3srq-gpaste-3.28.2/bin
patching script interpreter paths in /nix/store/xq2xmxkqa9cwyrfs9spf9a5q4l5g3srq-gpaste-3.28.2
checking for references to /build in /nix/store/xq2xmxkqa9cwyrfs9spf9a5q4l5g3srq-gpaste-3.28.2...
/nix/store/x9wc4xvz5q68dr4dsyd4wjdszkzgfy3d-gdm-3.28.2
/nix/store/b24w2ymv9x1whhyclihsvyfmws0xw23c-gnome-session-3.28.1
/nix/store/xq2xmxkqa9cwyrfs9spf9a5q4l5g3srq-gpaste-3.28.2
```
