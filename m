From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirp: 20180707 -> 20180815
Date: Fri, 17 Aug 2018 13:43:25 +0000
Message-ID: <45259.c413870270@nixpkgs.nixlore.dev>
In-Reply-To: <45259@nixpkgs.nixlore.dev>
References: <45259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45259#issuecomment-413870270
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45259&attempt_id=f7cfe8a8-4e8d-407d-a355-871139bb16da)

Attempted: chirp

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2n0y2k7bmgy03w90xg97ljsa9jy6dcac-chirp-daily-20180815
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2n0y2k7bmgy03w90xg97ljsa9jy6dcac-chirp-daily-20180815/bin
patching script interpreter paths in /nix/store/2n0y2k7bmgy03w90xg97ljsa9jy6dcac-chirp-daily-20180815
/nix/store/2n0y2k7bmgy03w90xg97ljsa9jy6dcac-chirp-daily-20180815/share/chirp/chirpw: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9gfk6klv3zajmibdsvn4yhz20z6vg5gw-python-2.7.15/bin/python"
/nix/store/2n0y2k7bmgy03w90xg97ljsa9jy6dcac-chirp-daily-20180815/share/chirp/rpttool: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9gfk6klv3zajmibdsvn4yhz20z6vg5gw-python-2.7.15/bin/python"
checking for references to /build in /nix/store/2n0y2k7bmgy03w90xg97ljsa9jy6dcac-chirp-daily-20180815...
/nix/store/2n0y2k7bmgy03w90xg97ljsa9jy6dcac-chirp-daily-20180815
```
