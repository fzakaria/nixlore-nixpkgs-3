From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tree: init at 0.18.0
Date: Tue, 22 May 2018 18:14:40 +0000
Message-ID: <40924.c391089380@nixpkgs.nixlore.dev>
In-Reply-To: <40924@nixpkgs.nixlore.dev>
References: <40924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40924#issuecomment-391089380
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40924&attempt_id=b8b72752-99b3-4734-a3e9-9ccf39c5a80d)

Attempted: cargo-tree

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/examples'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z3gzhdjwx2n5crywb3cq6yz48vvha656-cargo-tree-0.18.0
shrinking /nix/store/z3gzhdjwx2n5crywb3cq6yz48vvha656-cargo-tree-0.18.0/bin/cargo-tree
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z3gzhdjwx2n5crywb3cq6yz48vvha656-cargo-tree-0.18.0/bin
patching script interpreter paths in /nix/store/z3gzhdjwx2n5crywb3cq6yz48vvha656-cargo-tree-0.18.0
checking for references to /build in /nix/store/z3gzhdjwx2n5crywb3cq6yz48vvha656-cargo-tree-0.18.0...
/nix/store/z3gzhdjwx2n5crywb3cq6yz48vvha656-cargo-tree-0.18.0
```
