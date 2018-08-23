From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnatsd: init at 1.2.0
Date: Thu, 23 Aug 2018 20:45:38 +0000
Message-ID: <45351.c415565272@nixpkgs.nixlore.dev>
In-Reply-To: <45351@nixpkgs.nixlore.dev>
References: <45351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45351#issuecomment-415565272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45351&attempt_id=52b15bce-37b3-45b2-b3f0-80a5dd23b8de)

Attempted: gnatsd

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i8sf6v6784dbyi033x6amsgfi43s0k6i-gnatsd-1.2.0-bin
shrinking /nix/store/i8sf6v6784dbyi033x6amsgfi43s0k6i-gnatsd-1.2.0-bin/bin/gnatsd
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/i8sf6v6784dbyi033x6amsgfi43s0k6i-gnatsd-1.2.0-bin/bin
patching script interpreter paths in /nix/store/i8sf6v6784dbyi033x6amsgfi43s0k6i-gnatsd-1.2.0-bin
checking for references to /build in /nix/store/i8sf6v6784dbyi033x6amsgfi43s0k6i-gnatsd-1.2.0-bin...
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
/nix/store/i8sf6v6784dbyi033x6amsgfi43s0k6i-gnatsd-1.2.0-bin
```
