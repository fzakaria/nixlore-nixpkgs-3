From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.3.3 -> 3.3.4
Date: Wed, 14 Mar 2018 06:51:34 +0000
Message-ID: <36958.c372921946@nixpkgs.nixlore.dev>
In-Reply-To: <36958@nixpkgs.nixlore.dev>
References: <36958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36958#issuecomment-372921946
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36958&attempt_id=98e5acd4-43ee-4925-aefe-12b9b066f767)

Attempted: arangodb

Partial log (click to expand)
```
shrinking /nix/store/3k3f82xj4frwc2vsj1fpdi7mnkmaxx79-arangodb-3.3.4/bin/arangoexport
shrinking /nix/store/3k3f82xj4frwc2vsj1fpdi7mnkmaxx79-arangodb-3.3.4/bin/arangodump
shrinking /nix/store/3k3f82xj4frwc2vsj1fpdi7mnkmaxx79-arangodb-3.3.4/bin/arangobench
gzipping man pages under /nix/store/3k3f82xj4frwc2vsj1fpdi7mnkmaxx79-arangodb-3.3.4/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3k3f82xj4frwc2vsj1fpdi7mnkmaxx79-arangodb-3.3.4/bin  /nix/store/3k3f82xj4frwc2vsj1fpdi7mnkmaxx79-arangodb-3.3.4/sbin
patching script interpreter paths in /nix/store/3k3f82xj4frwc2vsj1fpdi7mnkmaxx79-arangodb-3.3.4
checking for references to /build in /nix/store/3k3f82xj4frwc2vsj1fpdi7mnkmaxx79-arangodb-3.3.4...
moving /nix/store/3k3f82xj4frwc2vsj1fpdi7mnkmaxx79-arangodb-3.3.4/sbin/* to /nix/store/3k3f82xj4frwc2vsj1fpdi7mnkmaxx79-arangodb-3.3.4/bin
/nix/store/3k3f82xj4frwc2vsj1fpdi7mnkmaxx79-arangodb-3.3.4
```
