From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doclifter: 2.17 -> 2.18
Date: Tue, 19 Jun 2018 21:40:02 +0000
Message-ID: <42277.c398555182@nixpkgs.nixlore.dev>
In-Reply-To: <42277@nixpkgs.nixlore.dev>
References: <42277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42277#issuecomment-398555182
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42277&attempt_id=4285ea2c-e425-49fc-bd4a-0cdc9b16736d)

Attempted: doclifter

Partial log (click to expand)
```
gzip <doclifter.1 >/nix/store/5rbxmll69ajjm7pq8whb2spkvrammp5g-doclifter-2.18/share/man/man1/doclifter.1.gz
rm doclifter.1
post-installation fixup
gzipping man pages under /nix/store/5rbxmll69ajjm7pq8whb2spkvrammp5g-doclifter-2.18/share/man/
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5rbxmll69ajjm7pq8whb2spkvrammp5g-doclifter-2.18/bin
patching script interpreter paths in /nix/store/5rbxmll69ajjm7pq8whb2spkvrammp5g-doclifter-2.18
/nix/store/5rbxmll69ajjm7pq8whb2spkvrammp5g-doclifter-2.18/bin/manlifter: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/mcdhm28xci86jq0saj0qnq5k06hd7av1-python-2.7.15/bin/python2"
/nix/store/5rbxmll69ajjm7pq8whb2spkvrammp5g-doclifter-2.18/bin/doclifter: interpreter directive changed from "/usr/bin/env python" to "/nix/store/mcdhm28xci86jq0saj0qnq5k06hd7av1-python-2.7.15/bin/python"
/nix/store/5rbxmll69ajjm7pq8whb2spkvrammp5g-doclifter-2.18
```
