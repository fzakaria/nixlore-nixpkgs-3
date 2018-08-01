From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termite: factor wrapper out into its own file
Date: Wed, 01 Aug 2018 14:08:22 +0000
Message-ID: <43691.c409587667@nixpkgs.nixlore.dev>
In-Reply-To: <43691@nixpkgs.nixlore.dev>
References: <43691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43691#issuecomment-409587667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43691&attempt_id=e97bf117-e579-49ad-b0df-d33f90d290e2)

Attempted: termite

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/lr1in190m7h4g1mwv5gskzis9vbkbx0x-termite-13/bin/termite
gzipping man pages under /nix/store/lr1in190m7h4g1mwv5gskzis9vbkbx0x-termite-13/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lr1in190m7h4g1mwv5gskzis9vbkbx0x-termite-13/bin
patching script interpreter paths in /nix/store/lr1in190m7h4g1mwv5gskzis9vbkbx0x-termite-13
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/56fqk34sbjj3a1fk0bm5kya0qrxyv4hd-termite-13-terminfo
/nix/store/lr1in190m7h4g1mwv5gskzis9vbkbx0x-termite-13
```
