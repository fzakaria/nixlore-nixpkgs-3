From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: 1.14.0 -> 1.14.92
Date: Fri, 23 Mar 2018 06:25:19 +0000
Message-ID: <37687.c375557243@nixpkgs.nixlore.dev>
In-Reply-To: <37687@nixpkgs.nixlore.dev>
References: <37687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37687#issuecomment-375557243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37687&attempt_id=ccc90970-b4f3-4731-a259-ccee1b5802b1)

Attempted: wayland

Partial log (click to expand)
```
shrinking /nix/store/f06b6sppm3wfx5b3qvw5lm896wc6jwf3-wayland-1.14.92/bin/wayland-scanner
shrinking /nix/store/f06b6sppm3wfx5b3qvw5lm896wc6jwf3-wayland-1.14.92/lib/libwayland-cursor.so.0.0.0
shrinking /nix/store/f06b6sppm3wfx5b3qvw5lm896wc6jwf3-wayland-1.14.92/lib/libwayland-server.so.0.1.0
shrinking /nix/store/f06b6sppm3wfx5b3qvw5lm896wc6jwf3-wayland-1.14.92/lib/libwayland-client.so.0.3.0
shrinking /nix/store/f06b6sppm3wfx5b3qvw5lm896wc6jwf3-wayland-1.14.92/lib/libwayland-egl.so.1.0.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f06b6sppm3wfx5b3qvw5lm896wc6jwf3-wayland-1.14.92/lib  /nix/store/f06b6sppm3wfx5b3qvw5lm896wc6jwf3-wayland-1.14.92/bin
patching script interpreter paths in /nix/store/f06b6sppm3wfx5b3qvw5lm896wc6jwf3-wayland-1.14.92
checking for references to /tmp/nix-build-wayland-1.14.92.drv-0 in /nix/store/f06b6sppm3wfx5b3qvw5lm896wc6jwf3-wayland-1.14.92...
/nix/store/f06b6sppm3wfx5b3qvw5lm896wc6jwf3-wayland-1.14.92
```
