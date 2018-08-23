From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subberthehut: init at 20
Date: Thu, 23 Aug 2018 08:54:49 +0000
Message-ID: <45366.c415342880@nixpkgs.nixlore.dev>
In-Reply-To: <45366@nixpkgs.nixlore.dev>
References: <45366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45366#issuecomment-415342880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45366&attempt_id=ad9a0d7f-718e-41cd-9c93-4ea57009f2cc)

Attempted: subberthehut

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zh5dk2ymbpqjvpak719m5ayqwxzh04cx-subberthehut-20
shrinking /nix/store/zh5dk2ymbpqjvpak719m5ayqwxzh04cx-subberthehut-20/bin/subberthehut
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/zh5dk2ymbpqjvpak719m5ayqwxzh04cx-subberthehut-20/bin
patching script interpreter paths in /nix/store/zh5dk2ymbpqjvpak719m5ayqwxzh04cx-subberthehut-20
checking for references to /build in /nix/store/zh5dk2ymbpqjvpak719m5ayqwxzh04cx-subberthehut-20...
/nix/store/zh5dk2ymbpqjvpak719m5ayqwxzh04cx-subberthehut-20
```
