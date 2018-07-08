From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-settings-daemon: 1.20.3 -> 1.21.0
Date: Sun, 08 Jul 2018 05:42:47 +0000
Message-ID: <43177.c403264204@nixpkgs.nixlore.dev>
In-Reply-To: <43177@nixpkgs.nixlore.dev>
References: <43177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43177#issuecomment-403264204
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43177&attempt_id=13e45d01-6da4-452e-a2fd-3ad1c8f5cb0a)

Attempted: mate.mate-settings-daemon

Partial log (click to expand)
```
shrinking /nix/store/rb77s61f3whdqq30y03rcf2gxz2drp4v-mate-settings-daemon-1.21.0/lib/mate-settings-daemon/libkeybindings.so
shrinking /nix/store/rb77s61f3whdqq30y03rcf2gxz2drp4v-mate-settings-daemon-1.21.0/libexec/.msd-datetime-mechanism-wrapped
shrinking /nix/store/rb77s61f3whdqq30y03rcf2gxz2drp4v-mate-settings-daemon-1.21.0/libexec/.mate-settings-daemon-wrapped
shrinking /nix/store/rb77s61f3whdqq30y03rcf2gxz2drp4v-mate-settings-daemon-1.21.0/libexec/.msd-locate-pointer-wrapped
gzipping man pages under /nix/store/rb77s61f3whdqq30y03rcf2gxz2drp4v-mate-settings-daemon-1.21.0/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rb77s61f3whdqq30y03rcf2gxz2drp4v-mate-settings-daemon-1.21.0/lib  /nix/store/rb77s61f3whdqq30y03rcf2gxz2drp4v-mate-settings-daemon-1.21.0/libexec
patching script interpreter paths in /nix/store/rb77s61f3whdqq30y03rcf2gxz2drp4v-mate-settings-daemon-1.21.0
checking for references to /build in /nix/store/rb77s61f3whdqq30y03rcf2gxz2drp4v-mate-settings-daemon-1.21.0...
/nix/store/rb77s61f3whdqq30y03rcf2gxz2drp4v-mate-settings-daemon-1.21.0
```
