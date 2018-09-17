From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkspellmm: 3.0.4 -> 3.0.5
Date: Mon, 17 Sep 2018 18:30:00 +0000
Message-ID: <46790.c422121781@nixpkgs.nixlore.dev>
In-Reply-To: <46790@nixpkgs.nixlore.dev>
References: <46790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46790#issuecomment-422121781
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46790&attempt_id=ad8fdfbd-1888-4e24-a364-4034d6c446d0)

Attempted: gtkspellmm

Partial log (click to expand)
```
make[1]: Leaving directory '/build/gtkspellmm-3.0.5'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/spz3llnzrjsb3v7miy6vfpr4f7kl02gj-gtkspellmm-3.0.5
shrinking /nix/store/spz3llnzrjsb3v7miy6vfpr4f7kl02gj-gtkspellmm-3.0.5/lib/libgtkspellmm-3.0.so.0.2.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/spz3llnzrjsb3v7miy6vfpr4f7kl02gj-gtkspellmm-3.0.5/lib
patching script interpreter paths in /nix/store/spz3llnzrjsb3v7miy6vfpr4f7kl02gj-gtkspellmm-3.0.5
checking for references to /build in /nix/store/spz3llnzrjsb3v7miy6vfpr4f7kl02gj-gtkspellmm-3.0.5...
/nix/store/spz3llnzrjsb3v7miy6vfpr4f7kl02gj-gtkspellmm-3.0.5
```
