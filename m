From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diff-pdf: init at 2017-12-30.
Date: Tue, 06 Feb 2018 18:33:42 +0000
Message-ID: <34674.c363520178@nixpkgs.nixlore.dev>
In-Reply-To: <34674@nixpkgs.nixlore.dev>
References: <34674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34674#issuecomment-363520178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34674&attempt_id=805bc108-3968-4afb-b99a-9be0c3d92523)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-diff-pdf-2017-12-30.drv-0/source'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l1k5sq9bnxvwfspak2gnxa01nfzsh0ir-diff-pdf-2017-12-30
shrinking /nix/store/l1k5sq9bnxvwfspak2gnxa01nfzsh0ir-diff-pdf-2017-12-30/bin/diff-pdf
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l1k5sq9bnxvwfspak2gnxa01nfzsh0ir-diff-pdf-2017-12-30/bin 
patching script interpreter paths in /nix/store/l1k5sq9bnxvwfspak2gnxa01nfzsh0ir-diff-pdf-2017-12-30
checking for references to /tmp/nix-build-diff-pdf-2017-12-30.drv-0 in /nix/store/l1k5sq9bnxvwfspak2gnxa01nfzsh0ir-diff-pdf-2017-12-30...
/nix/store/l1k5sq9bnxvwfspak2gnxa01nfzsh0ir-diff-pdf-2017-12-30
```
