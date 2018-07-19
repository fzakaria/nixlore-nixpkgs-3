From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xlog: init at 2.0.15
Date: Thu, 19 Jul 2018 06:21:04 +0000
Message-ID: <43606.c406167337@nixpkgs.nixlore.dev>
In-Reply-To: <43606@nixpkgs.nixlore.dev>
References: <43606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43606#issuecomment-406167337
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43606&attempt_id=5570be53-7aeb-43d4-b56b-582d3f23658b)

Attempted: xlog

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qxp53q2f9h3j25lgd750fpmxg63xjyn7-xlog-2.0.15
shrinking /nix/store/qxp53q2f9h3j25lgd750fpmxg63xjyn7-xlog-2.0.15/bin/xlog
gzipping man pages under /nix/store/qxp53q2f9h3j25lgd750fpmxg63xjyn7-xlog-2.0.15/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qxp53q2f9h3j25lgd750fpmxg63xjyn7-xlog-2.0.15/bin
patching script interpreter paths in /nix/store/qxp53q2f9h3j25lgd750fpmxg63xjyn7-xlog-2.0.15
checking for references to /build in /nix/store/qxp53q2f9h3j25lgd750fpmxg63xjyn7-xlog-2.0.15...
```
