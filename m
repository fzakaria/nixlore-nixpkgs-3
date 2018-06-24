From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpfm: 4.10.0 -> 4.10.1
Date: Sun, 24 Jun 2018 04:48:27 +0000
Message-ID: <42489.c399728880@nixpkgs.nixlore.dev>
In-Reply-To: <42489@nixpkgs.nixlore.dev>
References: <42489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42489#issuecomment-399728880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42489&attempt_id=a809fe7f-b224-4777-8c4b-ee19131844f8)

Attempted: libpfm

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libpfm-4.10.1/docs'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4sqayffg0vrh2lya3fb297fl27qzb4sj-libpfm-4.10.1
shrinking /nix/store/4sqayffg0vrh2lya3fb297fl27qzb4sj-libpfm-4.10.1/lib/libpfm.so.4.10.1
gzipping man pages under /nix/store/4sqayffg0vrh2lya3fb297fl27qzb4sj-libpfm-4.10.1/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4sqayffg0vrh2lya3fb297fl27qzb4sj-libpfm-4.10.1/lib
patching script interpreter paths in /nix/store/4sqayffg0vrh2lya3fb297fl27qzb4sj-libpfm-4.10.1
checking for references to /build in /nix/store/4sqayffg0vrh2lya3fb297fl27qzb4sj-libpfm-4.10.1...
/nix/store/4sqayffg0vrh2lya3fb297fl27qzb4sj-libpfm-4.10.1
```
