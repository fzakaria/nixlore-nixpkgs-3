From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catfish: 1.4.4 -> 1.4.6
Date: Fri, 31 Aug 2018 12:59:16 +0000
Message-ID: <45860.c417656136@nixpkgs.nixlore.dev>
In-Reply-To: <45860@nixpkgs.nixlore.dev>
References: <45860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45860#issuecomment-417656136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45860&attempt_id=5cd27455-f12f-49a6-a068-5bf3d8752912)

Attempted: catfish

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/avkw8d5nvgwjsih62aqql2mknh33m9ry-catfish-1.4.6/bin/catfish
shrinking RPATHs of ELF executables and libraries in /nix/store/avkw8d5nvgwjsih62aqql2mknh33m9ry-catfish-1.4.6
gzipping man pages under /nix/store/avkw8d5nvgwjsih62aqql2mknh33m9ry-catfish-1.4.6/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/avkw8d5nvgwjsih62aqql2mknh33m9ry-catfish-1.4.6/lib  /nix/store/avkw8d5nvgwjsih62aqql2mknh33m9ry-catfish-1.4.6/bin
patching script interpreter paths in /nix/store/avkw8d5nvgwjsih62aqql2mknh33m9ry-catfish-1.4.6
checking for references to /build in /nix/store/avkw8d5nvgwjsih62aqql2mknh33m9ry-catfish-1.4.6...
wrapping `/nix/store/avkw8d5nvgwjsih62aqql2mknh33m9ry-catfish-1.4.6/bin/.catfish-wrapped'...
/nix/store/avkw8d5nvgwjsih62aqql2mknh33m9ry-catfish-1.4.6
```
