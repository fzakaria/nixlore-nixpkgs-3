From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 335 -> 337
Date: Mon, 01 Oct 2018 19:25:59 +0000
Message-ID: <47615.c426032095@nixpkgs.nixlore.dev>
In-Reply-To: <47615@nixpkgs.nixlore.dev>
References: <47615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47615#issuecomment-426032095
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47615&attempt_id=6d9551a6-fb22-41e5-8366-a9936397c05b)

Attempted: xterm

Partial log (click to expand)
```
shrinking /nix/store/0jci63zry0lvfb21ai5p8z0cakzxnsw6-xterm-337/bin/.xterm-wrapped
shrinking /nix/store/0jci63zry0lvfb21ai5p8z0cakzxnsw6-xterm-337/bin/.resize-wrapped
gzipping man pages under /nix/store/0jci63zry0lvfb21ai5p8z0cakzxnsw6-xterm-337/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0jci63zry0lvfb21ai5p8z0cakzxnsw6-xterm-337/lib  /nix/store/0jci63zry0lvfb21ai5p8z0cakzxnsw6-xterm-337/bin
patching script interpreter paths in /nix/store/0jci63zry0lvfb21ai5p8z0cakzxnsw6-xterm-337
/nix/store/0jci63zry0lvfb21ai5p8z0cakzxnsw6-xterm-337/bin/.uxterm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/0jci63zry0lvfb21ai5p8z0cakzxnsw6-xterm-337/bin/.koi8rxterm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/0jci63zry0lvfb21ai5p8z0cakzxnsw6-xterm-337...
/nix/store/0jci63zry0lvfb21ai5p8z0cakzxnsw6-xterm-337
```
