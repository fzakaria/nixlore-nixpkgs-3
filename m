From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.0.1 -> 7.0.2
Date: Tue, 10 Apr 2018 18:02:43 +0000
Message-ID: <38690.c380193668@nixpkgs.nixlore.dev>
In-Reply-To: <38690@nixpkgs.nixlore.dev>
References: <38690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38690#issuecomment-380193668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38690&attempt_id=c73c4291-d704-436a-821e-10f7e8a7d418)

Attempted: tribler

Partial log (click to expand)
```
/nix/store/9m33w9fgn5in67i7q7amk3bgb6xnm48i-vlc-2.2.8/bin/svlc: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/9m33w9fgn5in67i7q7amk3bgb6xnm48i-vlc-2.2.8/bin/qvlc: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/9m33w9fgn5in67i7q7amk3bgb6xnm48i-vlc-2.2.8/bin/rvlc: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/9m33w9fgn5in67i7q7amk3bgb6xnm48i-vlc-2.2.8/bin/cvlc: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/9m33w9fgn5in67i7q7amk3bgb6xnm48i-vlc-2.2.8/share/vlc/utils/video-vlc-default.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/9m33w9fgn5in67i7q7amk3bgb6xnm48i-vlc-2.2.8/share/vlc/utils/audio-vlc-default.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/9m33w9fgn5in67i7q7amk3bgb6xnm48i-vlc-2.2.8/share/vlc/utils/gnome-vlc-default.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/9m33w9fgn5in67i7q7amk3bgb6xnm48i-vlc-2.2.8...
cannot build derivation '/nix/store/2kj7h10hhsz0hc5kb966gfidgxy9jl66-tribler-7.0.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/2kj7h10hhsz0hc5kb966gfidgxy9jl66-tribler-7.0.2.drv' failed
```
