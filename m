From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsung: Add package tsung version 1.7.0
Date: Sun, 16 Sep 2018 19:48:06 +0000
Message-ID: <46577.c421821092@nixpkgs.nixlore.dev>
In-Reply-To: <46577@nixpkgs.nixlore.dev>
References: <46577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46577#issuecomment-421821092
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46577&attempt_id=a48fa488-3c20-45c0-b180-5a29c60c6fdd)

Attempted: tsung

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7l6zchxrp05y4inm3hm61n4dsxag7npr-tsung-1.7.0
gzipping man pages under /nix/store/7l6zchxrp05y4inm3hm61n4dsxag7npr-tsung-1.7.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7l6zchxrp05y4inm3hm61n4dsxag7npr-tsung-1.7.0/lib  /nix/store/7l6zchxrp05y4inm3hm61n4dsxag7npr-tsung-1.7.0/bin
patching script interpreter paths in /nix/store/7l6zchxrp05y4inm3hm61n4dsxag7npr-tsung-1.7.0
/nix/store/7l6zchxrp05y4inm3hm61n4dsxag7npr-tsung-1.7.0/bin/tsung-recorder: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/7l6zchxrp05y4inm3hm61n4dsxag7npr-tsung-1.7.0/bin/tsung: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/7l6zchxrp05y4inm3hm61n4dsxag7npr-tsung-1.7.0...
/nix/store/7l6zchxrp05y4inm3hm61n4dsxag7npr-tsung-1.7.0
```
