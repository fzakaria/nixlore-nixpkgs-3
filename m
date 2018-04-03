From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvfs: fix non-deterministic build failure
Date: Tue, 03 Apr 2018 15:53:18 +0000
Message-ID: <38392.c378299993@nixpkgs.nixlore.dev>
In-Reply-To: <38392@nixpkgs.nixlore.dev>
References: <38392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38392#issuecomment-378299993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38392&attempt_id=76024fc0-353d-4ac7-a580-b77aba015638)

Attempted: gvfs, gnome3.gvfs

Partial log (click to expand)
```
/nix/store/r52jm4sy6y4n24yzqjdf92r68xgsb2g4-gvfs-1.36.0/bin/gvfs-copy: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/r52jm4sy6y4n24yzqjdf92r68xgsb2g4-gvfs-1.36.0/bin/gvfs-move: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/r52jm4sy6y4n24yzqjdf92r68xgsb2g4-gvfs-1.36.0/bin/gvfs-monitor-file: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/r52jm4sy6y4n24yzqjdf92r68xgsb2g4-gvfs-1.36.0/bin/gvfs-monitor-dir: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/r52jm4sy6y4n24yzqjdf92r68xgsb2g4-gvfs-1.36.0/bin/gvfs-mkdir: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/r52jm4sy6y4n24yzqjdf92r68xgsb2g4-gvfs-1.36.0/bin/gvfs-mime: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/r52jm4sy6y4n24yzqjdf92r68xgsb2g4-gvfs-1.36.0/bin/gvfs-less: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/r52jm4sy6y4n24yzqjdf92r68xgsb2g4-gvfs-1.36.0...
/nix/store/y1riwlzc5n7d8lihyj85qhrf6f5ighy9-gvfs-1.36.0
/nix/store/r52jm4sy6y4n24yzqjdf92r68xgsb2g4-gvfs-1.36.0
```
