From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dar: 2.5.16 -> 2.5.17
Date: Wed, 03 Oct 2018 21:43:04 +0000
Message-ID: <47817.c426813928@nixpkgs.nixlore.dev>
In-Reply-To: <47817@nixpkgs.nixlore.dev>
References: <47817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47817#issuecomment-426813928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47817&attempt_id=80164a8f-4c66-4891-826c-fa5412cba87c)

Attempted: dar

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-dar-2.5.17.drv-0/dar-2.5.17'
make[1]: Leaving directory '/private/tmp/nix-build-dar-2.5.17.drv-0/dar-2.5.17'
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/nj4kaix397hr5z6zh9r9qpjlkx114abd-dar-2.5.17/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nj4kaix397hr5z6zh9r9qpjlkx114abd-dar-2.5.17/lib  /nix/store/nj4kaix397hr5z6zh9r9qpjlkx114abd-dar-2.5.17/bin
patching script interpreter paths in /nix/store/nj4kaix397hr5z6zh9r9qpjlkx114abd-dar-2.5.17
/nix/store/nj4kaix397hr5z6zh9r9qpjlkx114abd-dar-2.5.17
```
