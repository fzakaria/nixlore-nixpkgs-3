From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slib: 3b2 -> 3b5
Date: Sun, 20 May 2018 01:36:32 +0000
Message-ID: <40769.c390451272@nixpkgs.nixlore.dev>
In-Reply-To: <40769@nixpkgs.nixlore.dev>
References: <40769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40769#issuecomment-390451272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40769&attempt_id=8a3473c1-de60-4a97-9dc3-0bc6cc629804)

Attempted: slibGuile

Partial log (click to expand)
```
scheme48: not found
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1rbdgb0kf9b68y15zhxffyspwxa4caji-slib-3b5
gzipping man pages under /nix/store/1rbdgb0kf9b68y15zhxffyspwxa4caji-slib-3b5/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1rbdgb0kf9b68y15zhxffyspwxa4caji-slib-3b5/lib  /nix/store/1rbdgb0kf9b68y15zhxffyspwxa4caji-slib-3b5/bin
patching script interpreter paths in /nix/store/1rbdgb0kf9b68y15zhxffyspwxa4caji-slib-3b5
/nix/store/1rbdgb0kf9b68y15zhxffyspwxa4caji-slib-3b5/bin/slib: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/1rbdgb0kf9b68y15zhxffyspwxa4caji-slib-3b5...
/nix/store/1rbdgb0kf9b68y15zhxffyspwxa4caji-slib-3b5
```
