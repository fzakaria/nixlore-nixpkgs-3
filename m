From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] darwin: don't include cf-private in framework dependencies
Date: Mon, 05 Nov 2018 18:43:50 +0000
Message-ID: <49768.c435987645@nixpkgs.nixlore.dev>
In-Reply-To: <49768@nixpkgs.nixlore.dev>
References: <49768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49768#issuecomment-435987645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49768&attempt_id=dacb5ed9-346a-4a50-a7a2-23857e245ac0)

Attempted: SDL, SDL2, atomicparsley

Partial log (click to expand)
```
/nix/store/8fyy3q8w783n63k8q2kxs5hb73p3lzyn-SDL-1.2.15/lib/libSDL-1.2.0.dylib: fixing dylib
/nix/store/8fyy3q8w783n63k8q2kxs5hb73p3lzyn-SDL-1.2.15/lib/libSDL-1.2.0.dylib: fixing dylib
gzipping man pages under /nix/store/kpiicihqqj7dy19ln4kkbrph7wrys5hc-SDL-1.2.15-dev/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kpiicihqqj7dy19ln4kkbrph7wrys5hc-SDL-1.2.15-dev/lib  /nix/store/kpiicihqqj7dy19ln4kkbrph7wrys5hc-SDL-1.2.15-dev/bin
patching script interpreter paths in /nix/store/kpiicihqqj7dy19ln4kkbrph7wrys5hc-SDL-1.2.15-dev
/nix/store/kpiicihqqj7dy19ln4kkbrph7wrys5hc-SDL-1.2.15-dev/bin/sdl-config: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/8fyy3q8w783n63k8q2kxs5hb73p3lzyn-SDL-1.2.15
/nix/store/qr49x1mndr48qayr6j9x9wm7l082qwg2-SDL2-2.0.8
/nix/store/n3vmdnxpla19ljl7h33g13hvnlqwqlww-atomicparsley-0.9.6
```
