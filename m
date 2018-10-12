From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: 16.1 -> 16.2
Date: Fri, 12 Oct 2018 04:34:50 +0000
Message-ID: <48253.c429201437@nixpkgs.nixlore.dev>
In-Reply-To: <48253@nixpkgs.nixlore.dev>
References: <48253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48253#issuecomment-429201437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48253&attempt_id=e5f9ffda-ec63-4642-ac2f-a009a72dbcb1)

Attempted: nano-wallet

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jprx333shmbs83xipq9a16kyij8m5p1b-nano-wallet-16.2
shrinking /nix/store/jprx333shmbs83xipq9a16kyij8m5p1b-nano-wallet-16.2/bin/nano_wallet
shrinking /nix/store/jprx333shmbs83xipq9a16kyij8m5p1b-nano-wallet-16.2/bin/rai_node
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jprx333shmbs83xipq9a16kyij8m5p1b-nano-wallet-16.2/lib  /nix/store/jprx333shmbs83xipq9a16kyij8m5p1b-nano-wallet-16.2/bin
patching script interpreter paths in /nix/store/jprx333shmbs83xipq9a16kyij8m5p1b-nano-wallet-16.2
checking for references to /build in /nix/store/jprx333shmbs83xipq9a16kyij8m5p1b-nano-wallet-16.2...
postPatchMkspecs
/nix/store/jprx333shmbs83xipq9a16kyij8m5p1b-nano-wallet-16.2
```
