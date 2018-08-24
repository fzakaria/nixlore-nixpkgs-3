From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipgrab: 3.6.8 -> 3.6.9
Date: Fri, 24 Aug 2018 19:15:49 +0000
Message-ID: <45603.c415856622@nixpkgs.nixlore.dev>
In-Reply-To: <45603@nixpkgs.nixlore.dev>
References: <45603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45603#issuecomment-415856622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45603&attempt_id=39039f84-30c1-4943-8766-87cc01dc6b4c)

Attempted: clipgrab

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dvascb3jk2w8zyw8mxc8rpp2i06kgzlq-clipgrab-3.6.9
shrinking /nix/store/dvascb3jk2w8zyw8mxc8rpp2i06kgzlq-clipgrab-3.6.9/bin/clipgrab
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dvascb3jk2w8zyw8mxc8rpp2i06kgzlq-clipgrab-3.6.9/bin
patching script interpreter paths in /nix/store/dvascb3jk2w8zyw8mxc8rpp2i06kgzlq-clipgrab-3.6.9
checking for references to /build in /nix/store/dvascb3jk2w8zyw8mxc8rpp2i06kgzlq-clipgrab-3.6.9...
/nix/store/dvascb3jk2w8zyw8mxc8rpp2i06kgzlq-clipgrab-3.6.9
```
