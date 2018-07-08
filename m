From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.libmatekbd: 1.20.2 -> 1.21.0
Date: Sun, 08 Jul 2018 07:35:21 +0000
Message-ID: <43193.c403269015@nixpkgs.nixlore.dev>
In-Reply-To: <43193@nixpkgs.nixlore.dev>
References: <43193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43193#issuecomment-403269015
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43193&attempt_id=4cece02b-45d3-4e95-96a6-8910c8aad5d7)

Attempted: mate.libmatekbd

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mi0icd9kgcwrwcpwm2n2rsmhn95ixb2m-libmatekbd-1.21.0
shrinking /nix/store/mi0icd9kgcwrwcpwm2n2rsmhn95ixb2m-libmatekbd-1.21.0/lib/libmatekbdui.so.4.2.0
shrinking /nix/store/mi0icd9kgcwrwcpwm2n2rsmhn95ixb2m-libmatekbd-1.21.0/lib/libmatekbd.so.4.2.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mi0icd9kgcwrwcpwm2n2rsmhn95ixb2m-libmatekbd-1.21.0/lib 
patching script interpreter paths in /nix/store/mi0icd9kgcwrwcpwm2n2rsmhn95ixb2m-libmatekbd-1.21.0
checking for references to /tmp/nix-build-libmatekbd-1.21.0.drv-0 in /nix/store/mi0icd9kgcwrwcpwm2n2rsmhn95ixb2m-libmatekbd-1.21.0...
/nix/store/mi0icd9kgcwrwcpwm2n2rsmhn95ixb2m-libmatekbd-1.21.0
```
