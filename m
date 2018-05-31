From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixes cargo-edit
Date: Thu, 31 May 2018 07:43:20 +0000
Message-ID: <39348.c393440428@nixpkgs.nixlore.dev>
In-Reply-To: <39348@nixpkgs.nixlore.dev>
References: <39348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39348#issuecomment-393440428
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39348&attempt_id=0456b4b3-38db-4cc4-9c39-41c18ba76e8e)

Attempted: cargo-edit

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rwizz2hx9sv43w6ndqc80s9q4wmz9gs0-cargo-edit-0.2.0
shrinking /nix/store/rwizz2hx9sv43w6ndqc80s9q4wmz9gs0-cargo-edit-0.2.0/bin/cargo-add
shrinking /nix/store/rwizz2hx9sv43w6ndqc80s9q4wmz9gs0-cargo-edit-0.2.0/bin/cargo-rm
shrinking /nix/store/rwizz2hx9sv43w6ndqc80s9q4wmz9gs0-cargo-edit-0.2.0/bin/cargo-upgrade
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rwizz2hx9sv43w6ndqc80s9q4wmz9gs0-cargo-edit-0.2.0/lib  /nix/store/rwizz2hx9sv43w6ndqc80s9q4wmz9gs0-cargo-edit-0.2.0/bin
patching script interpreter paths in /nix/store/rwizz2hx9sv43w6ndqc80s9q4wmz9gs0-cargo-edit-0.2.0
checking for references to /build in /nix/store/rwizz2hx9sv43w6ndqc80s9q4wmz9gs0-cargo-edit-0.2.0...
/nix/store/rwizz2hx9sv43w6ndqc80s9q4wmz9gs0-cargo-edit-0.2.0
```
