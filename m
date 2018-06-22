From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] I3-easyfocus
Date: Fri, 22 Jun 2018 08:11:47 +0000
Message-ID: <42361.c399360281@nixpkgs.nixlore.dev>
In-Reply-To: <42361@nixpkgs.nixlore.dev>
References: <42361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42361#issuecomment-399360281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42361&attempt_id=cc30e9d9-49cf-4823-af41-ccd255dbc60f)

Attempted: i3-easyfocus, i3ipc-glib

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r52f9yj409s9ic8vvs14ixl5a5k8bhfs-i3easyfocus-20180622
shrinking /nix/store/r52f9yj409s9ic8vvs14ixl5a5k8bhfs-i3easyfocus-20180622/bin/i3-easyfocus
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r52f9yj409s9ic8vvs14ixl5a5k8bhfs-i3easyfocus-20180622/bin
patching script interpreter paths in /nix/store/r52f9yj409s9ic8vvs14ixl5a5k8bhfs-i3easyfocus-20180622
checking for references to /build in /nix/store/r52f9yj409s9ic8vvs14ixl5a5k8bhfs-i3easyfocus-20180622...
/nix/store/r52f9yj409s9ic8vvs14ixl5a5k8bhfs-i3easyfocus-20180622
/nix/store/a48yx418j3if21c2ycjx3cpfpgk39fm4-i3ipc-glib-0.6.0
```
