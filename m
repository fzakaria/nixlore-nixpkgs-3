From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tevent: 0.9.36 -> 0.9.37
Date: Fri, 13 Jul 2018 01:56:30 +0000
Message-ID: <43451.c404702322@nixpkgs.nixlore.dev>
In-Reply-To: <43451@nixpkgs.nixlore.dev>
References: <43451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43451#issuecomment-404702322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43451&attempt_id=033b657e-6569-4242-85cc-466185d63e24)

Attempted: tevent

Partial log (click to expand)
```
'install' finished successfully (0.143s)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r8xwd9ls2jgm83fi8rw14cb3gc5bddfs-tevent-0.9.37
shrinking /nix/store/r8xwd9ls2jgm83fi8rw14cb3gc5bddfs-tevent-0.9.37/lib/python2.7/site-packages/_tevent.so
shrinking /nix/store/r8xwd9ls2jgm83fi8rw14cb3gc5bddfs-tevent-0.9.37/lib/libtevent.so.0.9.37
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r8xwd9ls2jgm83fi8rw14cb3gc5bddfs-tevent-0.9.37/lib
patching script interpreter paths in /nix/store/r8xwd9ls2jgm83fi8rw14cb3gc5bddfs-tevent-0.9.37
checking for references to /build in /nix/store/r8xwd9ls2jgm83fi8rw14cb3gc5bddfs-tevent-0.9.37...
/nix/store/r8xwd9ls2jgm83fi8rw14cb3gc5bddfs-tevent-0.9.37
```
