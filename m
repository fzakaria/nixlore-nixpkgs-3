From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost167: Add lockfree next_prior patch
Date: Sat, 21 Jul 2018 07:53:41 +0000
Message-ID: <43313.c406778814@nixpkgs.nixlore.dev>
In-Reply-To: <43313@nixpkgs.nixlore.dev>
References: <43313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43313#issuecomment-406778814
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43313&attempt_id=dea7d351-fd28-4a97-8b22-4d27af34c738)

Attempted: mpd

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hcfdkf3n7pq8zk1f8y90bqpzmvziv1wh-mpd-0.20.20
shrinking /nix/store/hcfdkf3n7pq8zk1f8y90bqpzmvziv1wh-mpd-0.20.20/bin/mpd
gzipping man pages under /nix/store/hcfdkf3n7pq8zk1f8y90bqpzmvziv1wh-mpd-0.20.20/share/man/
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hcfdkf3n7pq8zk1f8y90bqpzmvziv1wh-mpd-0.20.20/bin
patching script interpreter paths in /nix/store/hcfdkf3n7pq8zk1f8y90bqpzmvziv1wh-mpd-0.20.20
checking for references to /build in /nix/store/hcfdkf3n7pq8zk1f8y90bqpzmvziv1wh-mpd-0.20.20...
/nix/store/hcfdkf3n7pq8zk1f8y90bqpzmvziv1wh-mpd-0.20.20
```
