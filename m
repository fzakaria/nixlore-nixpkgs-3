From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pythonix: 0.1.0 -> 0.1.1
Date: Fri, 15 Jun 2018 10:55:11 +0000
Message-ID: <42065.c397586260@nixpkgs.nixlore.dev>
In-Reply-To: <42065@nixpkgs.nixlore.dev>
References: <42065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42065#issuecomment-397586260
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42065&attempt_id=6876c01a-5c85-4be9-a2ad-3312a2bc7813)

Attempted: python3.pkgs.pythonix

Partial log (click to expand)
```
[0/1] Installing files.
Installing src/nix.so to /nix/store/xikhja43yhgd1ph7gsgzfln10v086ffk-pythonix-0.1.1/lib/python3.6/site-packages/nix.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xikhja43yhgd1ph7gsgzfln10v086ffk-pythonix-0.1.1
shrinking /nix/store/xikhja43yhgd1ph7gsgzfln10v086ffk-pythonix-0.1.1/lib/python3.6/site-packages/nix.so
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xikhja43yhgd1ph7gsgzfln10v086ffk-pythonix-0.1.1/lib
patching script interpreter paths in /nix/store/xikhja43yhgd1ph7gsgzfln10v086ffk-pythonix-0.1.1
checking for references to /build in /nix/store/xikhja43yhgd1ph7gsgzfln10v086ffk-pythonix-0.1.1...
/nix/store/xikhja43yhgd1ph7gsgzfln10v086ffk-pythonix-0.1.1
```
