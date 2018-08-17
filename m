From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipster: 2.0.0 -> 2.0.1
Date: Fri, 17 Aug 2018 11:14:35 +0000
Message-ID: <45240.c413834146@nixpkgs.nixlore.dev>
In-Reply-To: <45240@nixpkgs.nixlore.dev>
References: <45240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45240#issuecomment-413834146
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45240&attempt_id=4bb705d7-677f-4a24-b297-f5dc21b52163)

Attempted: clipster

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x890kd982fg4x6qil5ah5p567kmydl32-clipster-2.0.1
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x890kd982fg4x6qil5ah5p567kmydl32-clipster-2.0.1/bin
patching script interpreter paths in /nix/store/x890kd982fg4x6qil5ah5p567kmydl32-clipster-2.0.1
/nix/store/x890kd982fg4x6qil5ah5p567kmydl32-clipster-2.0.1/bin/clipster: interpreter directive changed from "/usr/bin/python3" to "/nix/store/93ajrsz3yvixclg2pxq8sgly0i5zyhnb-python3-3.6.6-env/bin/python3"
checking for references to /build in /nix/store/x890kd982fg4x6qil5ah5p567kmydl32-clipster-2.0.1...
Wrapping program /nix/store/x890kd982fg4x6qil5ah5p567kmydl32-clipster-2.0.1/bin/clipster
/nix/store/x890kd982fg4x6qil5ah5p567kmydl32-clipster-2.0.1
```
