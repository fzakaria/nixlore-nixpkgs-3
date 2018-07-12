From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termite: Add support for macOS
Date: Thu, 12 Jul 2018 19:00:25 +0000
Message-ID: <43415.c404616440@nixpkgs.nixlore.dev>
In-Reply-To: <43415@nixpkgs.nixlore.dev>
References: <43415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43415#issuecomment-404616440
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43415&attempt_id=a6a5f949-9e3d-461b-a701-795b4c10034c)

Attempted: termite

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/i62ahhmb8a7j9pymak90k7qicw1fgnzs-termite-13/bin/termite
gzipping man pages under /nix/store/i62ahhmb8a7j9pymak90k7qicw1fgnzs-termite-13/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/i62ahhmb8a7j9pymak90k7qicw1fgnzs-termite-13/bin
patching script interpreter paths in /nix/store/i62ahhmb8a7j9pymak90k7qicw1fgnzs-termite-13
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/2n5k1lqw99k41lbr5zri871m3cgjl7gh-termite-13-terminfo
/nix/store/i62ahhmb8a7j9pymak90k7qicw1fgnzs-termite-13
```
