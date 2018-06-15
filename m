From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pythonix: 0.1.0 -> 0.1.1
Date: Fri, 15 Jun 2018 10:57:41 +0000
Message-ID: <42065.c397586739@nixpkgs.nixlore.dev>
In-Reply-To: <42065@nixpkgs.nixlore.dev>
References: <42065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42065#issuecomment-397586739
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42065&attempt_id=b34bc0f3-ddae-47e5-ade9-a925a58995e4)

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
