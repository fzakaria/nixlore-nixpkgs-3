From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libytnef: 1.9.2 -> 1.9.3
Date: Sat, 11 Aug 2018 01:11:29 +0000
Message-ID: <44662.c412240516@nixpkgs.nixlore.dev>
In-Reply-To: <44662@nixpkgs.nixlore.dev>
References: <44662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44662#issuecomment-412240516
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44662&attempt_id=67ca8b6c-52e2-4f01-82b2-64d07229f6e2)

Attempted: claws-mail

Partial log (click to expand)
```
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3jhrw9dm913r72papyhh39bjim3qgqhx-claws-mail-3.16.0/lib  /nix/store/3jhrw9dm913r72papyhh39bjim3qgqhx-claws-mail-3.16.0/bin
patching script interpreter paths in /nix/store/3jhrw9dm913r72papyhh39bjim3qgqhx-claws-mail-3.16.0
checking for references to /build in /nix/store/3jhrw9dm913r72papyhh39bjim3qgqhx-claws-mail-3.16.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/h0wva3n8zv79p6vf8z39wh3gvjay4kfx-claws-mail-3.16.0-dev
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h0wva3n8zv79p6vf8z39wh3gvjay4kfx-claws-mail-3.16.0-dev/lib
patching script interpreter paths in /nix/store/h0wva3n8zv79p6vf8z39wh3gvjay4kfx-claws-mail-3.16.0-dev
checking for references to /build in /nix/store/h0wva3n8zv79p6vf8z39wh3gvjay4kfx-claws-mail-3.16.0-dev...
/nix/store/3jhrw9dm913r72papyhh39bjim3qgqhx-claws-mail-3.16.0
```
