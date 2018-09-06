From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, bintools-wrapper: simply symlink man and info outputs
Date: Thu, 06 Sep 2018 11:27:09 +0000
Message-ID: <46115.c419059810@nixpkgs.nixlore.dev>
In-Reply-To: <46115@nixpkgs.nixlore.dev>
References: <46115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46115#issuecomment-419059810
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46115&attempt_id=22433db4-a29c-4b61-9f3d-9f3a167f7691)

Attempted: stdenv

Partial log (click to expand)
```
shrinking /nix/store/hnh3h8699g5zhkhgr79vf1n95gvqqla1-findutils-4.6.0/bin/find
gzipping man pages under /nix/store/hnh3h8699g5zhkhgr79vf1n95gvqqla1-findutils-4.6.0/share/man/
strip is /nix/store/8zbl35kgg8v7gircl3pvy9027vslll1q-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/hnh3h8699g5zhkhgr79vf1n95gvqqla1-findutils-4.6.0/libexec  /nix/store/hnh3h8699g5zhkhgr79vf1n95gvqqla1-findutils-4.6.0/bin
checking for references to /build in /nix/store/hnh3h8699g5zhkhgr79vf1n95gvqqla1-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/2rcyqrbldqb65mp3qjnzmh7ab2qgirr4-findutils-4.6.0-info
strip is /nix/store/8zbl35kgg8v7gircl3pvy9027vslll1q-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/2rcyqrbldqb65mp3qjnzmh7ab2qgirr4-findutils-4.6.0-info...
building '/nix/store/34ml5g2b9w3sirhs3qh6352y5b6p3jla-stdenv-linux.drv'...
/nix/store/n9q2ai9qjwl68p5cazkknma2lksrzzgs-stdenv-linux
```
