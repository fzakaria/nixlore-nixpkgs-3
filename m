From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: 2.6 -> 2.7
Date: Tue, 22 May 2018 18:51:44 +0000
Message-ID: <40935.c391101434@nixpkgs.nixlore.dev>
In-Reply-To: <40935@nixpkgs.nixlore.dev>
References: <40935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40935#issuecomment-391101434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40935&attempt_id=e25f53fb-c59f-4e32-aaef-f4be16439189)

Attempted: tmux

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gh0xjfi5flcn5fbw9mccfiqhsi1zs3lq-tmux-2.7/bin
patching script interpreter paths in /nix/store/gh0xjfi5flcn5fbw9mccfiqhsi1zs3lq-tmux-2.7
checking for references to /build in /nix/store/gh0xjfi5flcn5fbw9mccfiqhsi1zs3lq-tmux-2.7...
shrinking RPATHs of ELF executables and libraries in /nix/store/d2yqn6wrzb4vg76ajc3avfi5j42y2jsi-tmux-2.7-man
gzipping man pages under /nix/store/d2yqn6wrzb4vg76ajc3avfi5j42y2jsi-tmux-2.7-man/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/d2yqn6wrzb4vg76ajc3avfi5j42y2jsi-tmux-2.7-man
checking for references to /build in /nix/store/d2yqn6wrzb4vg76ajc3avfi5j42y2jsi-tmux-2.7-man...
/nix/store/gh0xjfi5flcn5fbw9mccfiqhsi1zs3lq-tmux-2.7
```
