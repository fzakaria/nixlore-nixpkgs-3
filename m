From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openorienteering-mapper: 0.8.2 -> 0.8.3
Date: Sat, 27 Oct 2018 06:56:18 +0000
Message-ID: <49217.c433596906@nixpkgs.nixlore.dev>
In-Reply-To: <49217@nixpkgs.nixlore.dev>
References: <49217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49217#issuecomment-433596906
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49217&attempt_id=e3a84365-bc7b-460f-995b-3b6530e1581b)

Attempted: openorienteering-mapper

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mxby328y53waca7rydn902fpd63l3zqv-OpenOrienteering-Mapper-0.8.3
shrinking /nix/store/mxby328y53waca7rydn902fpd63l3zqv-OpenOrienteering-Mapper-0.8.3/bin/Mapper
gzipping man pages under /nix/store/mxby328y53waca7rydn902fpd63l3zqv-OpenOrienteering-Mapper-0.8.3/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mxby328y53waca7rydn902fpd63l3zqv-OpenOrienteering-Mapper-0.8.3/bin
patching script interpreter paths in /nix/store/mxby328y53waca7rydn902fpd63l3zqv-OpenOrienteering-Mapper-0.8.3
checking for references to /build in /nix/store/mxby328y53waca7rydn902fpd63l3zqv-OpenOrienteering-Mapper-0.8.3...
postPatchMkspecs
```
