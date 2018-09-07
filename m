From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drumgizmo: 0.9.15 -> 0.9.16
Date: Fri, 07 Sep 2018 07:11:20 +0000
Message-ID: <46296.c419345281@nixpkgs.nixlore.dev>
In-Reply-To: <46296@nixpkgs.nixlore.dev>
References: <46296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46296#issuecomment-419345281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46296&attempt_id=dc13f891-344d-4241-9c93-a72e3d9220be)

Attempted: drumgizmo

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/4ky5l7l0r0xa88ffj1blp1cmpi1nkvjd-drumgizmo-0.9.16
shrinking /nix/store/4ky5l7l0r0xa88ffj1blp1cmpi1nkvjd-drumgizmo-0.9.16/bin/dgreftest
shrinking /nix/store/4ky5l7l0r0xa88ffj1blp1cmpi1nkvjd-drumgizmo-0.9.16/bin/drumgizmo
shrinking /nix/store/4ky5l7l0r0xa88ffj1blp1cmpi1nkvjd-drumgizmo-0.9.16/lib/lv2/drumgizmo.lv2/drumgizmo.so
gzipping man pages under /nix/store/4ky5l7l0r0xa88ffj1blp1cmpi1nkvjd-drumgizmo-0.9.16/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4ky5l7l0r0xa88ffj1blp1cmpi1nkvjd-drumgizmo-0.9.16/lib  /nix/store/4ky5l7l0r0xa88ffj1blp1cmpi1nkvjd-drumgizmo-0.9.16/bin
patching script interpreter paths in /nix/store/4ky5l7l0r0xa88ffj1blp1cmpi1nkvjd-drumgizmo-0.9.16
checking for references to /build in /nix/store/4ky5l7l0r0xa88ffj1blp1cmpi1nkvjd-drumgizmo-0.9.16...
/nix/store/4ky5l7l0r0xa88ffj1blp1cmpi1nkvjd-drumgizmo-0.9.16
```
