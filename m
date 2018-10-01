From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 335 -> 337
Date: Mon, 01 Oct 2018 19:25:58 +0000
Message-ID: <47615.c426032081@nixpkgs.nixlore.dev>
In-Reply-To: <47615@nixpkgs.nixlore.dev>
References: <47615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47615#issuecomment-426032081
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47615&attempt_id=b41b8552-ae43-49ec-819b-17b690316848)

Attempted: xterm

Partial log (click to expand)
```
shrinking /nix/store/f59f679h6n70lmxk4irzxccd7w6xml53-xterm-337/bin/.resize-wrapped
shrinking /nix/store/f59f679h6n70lmxk4irzxccd7w6xml53-xterm-337/bin/.xterm-wrapped
gzipping man pages under /nix/store/f59f679h6n70lmxk4irzxccd7w6xml53-xterm-337/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f59f679h6n70lmxk4irzxccd7w6xml53-xterm-337/lib  /nix/store/f59f679h6n70lmxk4irzxccd7w6xml53-xterm-337/bin
patching script interpreter paths in /nix/store/f59f679h6n70lmxk4irzxccd7w6xml53-xterm-337
/nix/store/f59f679h6n70lmxk4irzxccd7w6xml53-xterm-337/bin/.koi8rxterm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/f59f679h6n70lmxk4irzxccd7w6xml53-xterm-337/bin/.uxterm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/f59f679h6n70lmxk4irzxccd7w6xml53-xterm-337...
/nix/store/f59f679h6n70lmxk4irzxccd7w6xml53-xterm-337
```
