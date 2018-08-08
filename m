From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-dns: 2.6.8 -> 2.7.0
Date: Wed, 08 Aug 2018 21:30:55 +0000
Message-ID: <44765.c411559061@nixpkgs.nixlore.dev>
In-Reply-To: <44765@nixpkgs.nixlore.dev>
References: <44765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44765#issuecomment-411559061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44765&attempt_id=05887c15-a219-41e2-92fa-b0ab1d505608)

Attempted: knot-dns

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/w84jhx88wp75h74nch8lbrs4gq3pj1nh-knot-dns-2.7.0-bin/bin  /nix/store/w84jhx88wp75h74nch8lbrs4gq3pj1nh-knot-dns-2.7.0-bin/sbin
patching script interpreter paths in /nix/store/w84jhx88wp75h74nch8lbrs4gq3pj1nh-knot-dns-2.7.0-bin
moving /nix/store/w84jhx88wp75h74nch8lbrs4gq3pj1nh-knot-dns-2.7.0-bin/sbin/* to /nix/store/w84jhx88wp75h74nch8lbrs4gq3pj1nh-knot-dns-2.7.0-bin/bin
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fkfhbkb2dx81s45xxf9yknlb2pzv63zq-knot-dns-2.7.0/lib
patching script interpreter paths in /nix/store/fkfhbkb2dx81s45xxf9yknlb2pzv63zq-knot-dns-2.7.0
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rl17cvg11q9rrl0gyp5svl4jdgvkb17z-knot-dns-2.7.0-dev/lib
patching script interpreter paths in /nix/store/rl17cvg11q9rrl0gyp5svl4jdgvkb17z-knot-dns-2.7.0-dev
/nix/store/w84jhx88wp75h74nch8lbrs4gq3pj1nh-knot-dns-2.7.0-bin
```
