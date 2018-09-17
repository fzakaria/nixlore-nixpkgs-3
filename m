From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkspellmm: 3.0.4 -> 3.0.5
Date: Mon, 17 Sep 2018 18:31:28 +0000
Message-ID: <46790.c422122239@nixpkgs.nixlore.dev>
In-Reply-To: <46790@nixpkgs.nixlore.dev>
References: <46790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46790#issuecomment-422122239
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46790&attempt_id=88b56eeb-cdbb-4066-8802-24f3b227efa0)

Attempted: gtkspellmm

Partial log (click to expand)
```
make[1]: Leaving directory '/build/gtkspellmm-3.0.5'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hi5ybx1yij3f32m4a1gysri5sbh515zg-gtkspellmm-3.0.5
shrinking /nix/store/hi5ybx1yij3f32m4a1gysri5sbh515zg-gtkspellmm-3.0.5/lib/libgtkspellmm-3.0.so.0.2.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hi5ybx1yij3f32m4a1gysri5sbh515zg-gtkspellmm-3.0.5/lib
patching script interpreter paths in /nix/store/hi5ybx1yij3f32m4a1gysri5sbh515zg-gtkspellmm-3.0.5
checking for references to /build in /nix/store/hi5ybx1yij3f32m4a1gysri5sbh515zg-gtkspellmm-3.0.5...
/nix/store/hi5ybx1yij3f32m4a1gysri5sbh515zg-gtkspellmm-3.0.5
```
