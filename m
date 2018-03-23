From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-gtk: fix symlink errors, add withPolkit option
Date: Fri, 23 Mar 2018 14:22:54 +0000
Message-ID: <37184.c375681027@nixpkgs.nixlore.dev>
In-Reply-To: <37184@nixpkgs.nixlore.dev>
References: <37184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37184#issuecomment-375681027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37184&attempt_id=a59ecbbd-cefb-42f2-ac19-18e7a551369d)

Attempted: spice-gtk

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sq2684avgnmi9yjdavaxbq8kc91ss3za-spice-gtk-0.34/lib  /nix/store/sq2684avgnmi9yjdavaxbq8kc91ss3za-spice-gtk-0.34/bin
patching script interpreter paths in /nix/store/sq2684avgnmi9yjdavaxbq8kc91ss3za-spice-gtk-0.34
checking for references to /build in /nix/store/sq2684avgnmi9yjdavaxbq8kc91ss3za-spice-gtk-0.34...
shrinking RPATHs of ELF executables and libraries in /nix/store/nv3jwvh691ldwc0zmqx93pq295jgd7mi-spice-gtk-0.34-dev
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nv3jwvh691ldwc0zmqx93pq295jgd7mi-spice-gtk-0.34-dev/lib
patching script interpreter paths in /nix/store/nv3jwvh691ldwc0zmqx93pq295jgd7mi-spice-gtk-0.34-dev
checking for references to /build in /nix/store/nv3jwvh691ldwc0zmqx93pq295jgd7mi-spice-gtk-0.34-dev...
/nix/store/sq2684avgnmi9yjdavaxbq8kc91ss3za-spice-gtk-0.34
```
