From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entr: 4.0 -> 4.1
Date: Tue, 19 Jun 2018 19:14:43 +0000
Message-ID: <42260.c398512983@nixpkgs.nixlore.dev>
In-Reply-To: <42260@nixpkgs.nixlore.dev>
References: <42260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42260#issuecomment-398512983
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42260&attempt_id=caf760f8-5429-481b-86cb-4e255b86dca0)

Attempted: entr

Partial log (click to expand)
```
installing
install flags: SHELL=/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/bash PREFIX=\$\(out\) install
install entr /nix/store/dnxx5nq01v7lwbppkcsps1aj0z9pq65c-entr-4.1/bin
install -m 644 entr.1 /nix/store/dnxx5nq01v7lwbppkcsps1aj0z9pq65c-entr-4.1/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/dnxx5nq01v7lwbppkcsps1aj0z9pq65c-entr-4.1/share/man/
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/dnxx5nq01v7lwbppkcsps1aj0z9pq65c-entr-4.1/bin
patching script interpreter paths in /nix/store/dnxx5nq01v7lwbppkcsps1aj0z9pq65c-entr-4.1
/nix/store/dnxx5nq01v7lwbppkcsps1aj0z9pq65c-entr-4.1
```
