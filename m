From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drumgizmo: 0.9.15 -> 0.9.16
Date: Fri, 07 Sep 2018 07:21:07 +0000
Message-ID: <46296.c419347356@nixpkgs.nixlore.dev>
In-Reply-To: <46296@nixpkgs.nixlore.dev>
References: <46296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46296#issuecomment-419347356
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46296&attempt_id=4944702b-9454-49ac-87ca-f88ca0b136ae)

Attempted: drumgizmo

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/7nsqsakqdhkq73kcnprl452ar7pqps08-drumgizmo-0.9.16
shrinking /nix/store/7nsqsakqdhkq73kcnprl452ar7pqps08-drumgizmo-0.9.16/bin/dgreftest
shrinking /nix/store/7nsqsakqdhkq73kcnprl452ar7pqps08-drumgizmo-0.9.16/bin/drumgizmo
shrinking /nix/store/7nsqsakqdhkq73kcnprl452ar7pqps08-drumgizmo-0.9.16/lib/lv2/drumgizmo.lv2/drumgizmo.so
gzipping man pages under /nix/store/7nsqsakqdhkq73kcnprl452ar7pqps08-drumgizmo-0.9.16/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7nsqsakqdhkq73kcnprl452ar7pqps08-drumgizmo-0.9.16/lib  /nix/store/7nsqsakqdhkq73kcnprl452ar7pqps08-drumgizmo-0.9.16/bin
patching script interpreter paths in /nix/store/7nsqsakqdhkq73kcnprl452ar7pqps08-drumgizmo-0.9.16
checking for references to /build in /nix/store/7nsqsakqdhkq73kcnprl452ar7pqps08-drumgizmo-0.9.16...
/nix/store/7nsqsakqdhkq73kcnprl452ar7pqps08-drumgizmo-0.9.16
```
