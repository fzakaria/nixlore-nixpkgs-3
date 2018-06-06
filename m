From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptoverif: 1.28 -> 2.00
Date: Wed, 06 Jun 2018 12:15:44 +0000
Message-ID: <41570.c395047618@nixpkgs.nixlore.dev>
In-Reply-To: <41570@nixpkgs.nixlore.dev>
References: <41570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41570#issuecomment-395047618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41570&attempt_id=ffb7b797-6d37-45db-94e9-a1a138bc45bb)

Attempted: cryptoverif

Partial log (click to expand)
```
Use String.uppercase_ascii instead.
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/721zczbi65254x0f4a9p9rxy5vla30kc-cryptoverif-2.00
shrinking /nix/store/721zczbi65254x0f4a9p9rxy5vla30kc-cryptoverif-2.00/bin/cryptoverif
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/721zczbi65254x0f4a9p9rxy5vla30kc-cryptoverif-2.00/libexec  /nix/store/721zczbi65254x0f4a9p9rxy5vla30kc-cryptoverif-2.00/bin
patching script interpreter paths in /nix/store/721zczbi65254x0f4a9p9rxy5vla30kc-cryptoverif-2.00
checking for references to /build in /nix/store/721zczbi65254x0f4a9p9rxy5vla30kc-cryptoverif-2.00...
/nix/store/721zczbi65254x0f4a9p9rxy5vla30kc-cryptoverif-2.00
```
