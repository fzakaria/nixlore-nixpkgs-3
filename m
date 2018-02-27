From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinfinity: 0.6.5 -> 0.7.1
Date: Tue, 27 Feb 2018 05:42:55 +0000
Message-ID: <35776.c368754433@nixpkgs.nixlore.dev>
In-Reply-To: <35776@nixpkgs.nixlore.dev>
References: <35776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35776#issuecomment-368754433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35776&attempt_id=32aa2baf-3b36-4824-827b-502092912c5d)

Partial log (click to expand)
```
post-installation fixup
Removing /nix/store/bl4k9m05mbhzwm8r2z6x2aqnqd2gdml0-libinfinity-0.7.1/share/gtk-doc
rmdir: failed to remove '/nix/store/bl4k9m05mbhzwm8r2z6x2aqnqd2gdml0-libinfinity-0.7.1/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/bl4k9m05mbhzwm8r2z6x2aqnqd2gdml0-libinfinity-0.7.1
shrinking /nix/store/bl4k9m05mbhzwm8r2z6x2aqnqd2gdml0-libinfinity-0.7.1/lib/libinftext-0.7.so.0.0.0
shrinking /nix/store/bl4k9m05mbhzwm8r2z6x2aqnqd2gdml0-libinfinity-0.7.1/lib/libinfinity-0.7.so.0.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bl4k9m05mbhzwm8r2z6x2aqnqd2gdml0-libinfinity-0.7.1/lib 
patching script interpreter paths in /nix/store/bl4k9m05mbhzwm8r2z6x2aqnqd2gdml0-libinfinity-0.7.1
checking for references to /tmp/nix-build-libinfinity-0.7.1.drv-0 in /nix/store/bl4k9m05mbhzwm8r2z6x2aqnqd2gdml0-libinfinity-0.7.1...
```
