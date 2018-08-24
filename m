From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openorienteering-mapper: 0.8.1.2 -> 0.8.2
Date: Fri, 24 Aug 2018 07:16:42 +0000
Message-ID: <45552.c415673810@nixpkgs.nixlore.dev>
In-Reply-To: <45552@nixpkgs.nixlore.dev>
References: <45552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45552#issuecomment-415673810
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45552&attempt_id=851964fb-c3af-4769-930e-b4be060d10c2)

Attempted: openorienteering-mapper

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/im0b7hxir5w5m568364v72y2gm4ccv32-OpenOrienteering-Mapper-0.8.2
shrinking /nix/store/im0b7hxir5w5m568364v72y2gm4ccv32-OpenOrienteering-Mapper-0.8.2/bin/Mapper
gzipping man pages under /nix/store/im0b7hxir5w5m568364v72y2gm4ccv32-OpenOrienteering-Mapper-0.8.2/share/man/
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/im0b7hxir5w5m568364v72y2gm4ccv32-OpenOrienteering-Mapper-0.8.2/bin
patching script interpreter paths in /nix/store/im0b7hxir5w5m568364v72y2gm4ccv32-OpenOrienteering-Mapper-0.8.2
checking for references to /build in /nix/store/im0b7hxir5w5m568364v72y2gm4ccv32-OpenOrienteering-Mapper-0.8.2...
postPatchMkspecs
```
