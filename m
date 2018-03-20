From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua51Packages.lgi: 0.9.1 -> 0.9.2
Date: Tue, 20 Mar 2018 17:10:58 +0000
Message-ID: <37468.c374679902@nixpkgs.nixlore.dev>
In-Reply-To: <37468@nixpkgs.nixlore.dev>
References: <37468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37468#issuecomment-374679902
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37468&attempt_id=a3f04aa6-a8c8-41d8-b8ca-cd95fe6e0fb5)

Attempted: lua51Packages.lgi

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zqpvj4y5sc6rlz22jak7c2qyw12v7bf4-lgi-0.9.2
shrinking /nix/store/zqpvj4y5sc6rlz22jak7c2qyw12v7bf4-lgi-0.9.2/lib/lua/5.1/lgi/corelgilua51.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zqpvj4y5sc6rlz22jak7c2qyw12v7bf4-lgi-0.9.2/lib
patching script interpreter paths in /nix/store/zqpvj4y5sc6rlz22jak7c2qyw12v7bf4-lgi-0.9.2
checking for references to /build in /nix/store/zqpvj4y5sc6rlz22jak7c2qyw12v7bf4-lgi-0.9.2...
/nix/store/zqpvj4y5sc6rlz22jak7c2qyw12v7bf4-lgi-0.9.2
```
