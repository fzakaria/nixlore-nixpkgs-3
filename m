From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disorderfs: 0.5.3 -> 0.5.4
Date: Wed, 03 Oct 2018 21:23:38 +0000
Message-ID: <47815.c426808689@nixpkgs.nixlore.dev>
In-Reply-To: <47815@nixpkgs.nixlore.dev>
References: <47815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47815#issuecomment-426808689
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47815&attempt_id=d602b6ff-6339-4baf-9b56-217b7306d8b3)

Attempted: disorderfs

Partial log (click to expand)
```
install -m 644 disorderfs.1 /nix/store/2625w9wx08disvzbya0dsgn7pdld029q-disorderfs-0.5.4/share/man/man1/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2625w9wx08disvzbya0dsgn7pdld029q-disorderfs-0.5.4
shrinking /nix/store/2625w9wx08disvzbya0dsgn7pdld029q-disorderfs-0.5.4/bin/disorderfs
gzipping man pages under /nix/store/2625w9wx08disvzbya0dsgn7pdld029q-disorderfs-0.5.4/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2625w9wx08disvzbya0dsgn7pdld029q-disorderfs-0.5.4/bin
patching script interpreter paths in /nix/store/2625w9wx08disvzbya0dsgn7pdld029q-disorderfs-0.5.4
checking for references to /build in /nix/store/2625w9wx08disvzbya0dsgn7pdld029q-disorderfs-0.5.4...
/nix/store/2625w9wx08disvzbya0dsgn7pdld029q-disorderfs-0.5.4
```
