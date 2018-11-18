From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree: 1.7.0 -> 1.8.0
Date: Sun, 18 Nov 2018 07:31:16 +0000
Message-ID: <50548.c439673526@nixpkgs.nixlore.dev>
In-Reply-To: <50548@nixpkgs.nixlore.dev>
References: <50548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50548#issuecomment-439673526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50548&attempt_id=c6296b67-06c5-41cb-a490-d9405886c147)

Attempted: tree

Partial log (click to expand)
```
if [ -e tree ]; then \
        install tree /nix/store/32iqgmmkwr0qbrbxab87rdfhcz6jc027-tree-1.8.0/bin/tree; \
fi
install doc/tree.1 /nix/store/32iqgmmkwr0qbrbxab87rdfhcz6jc027-tree-1.8.0/share/man/man1/tree.1
post-installation fixup
gzipping man pages under /nix/store/32iqgmmkwr0qbrbxab87rdfhcz6jc027-tree-1.8.0/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/32iqgmmkwr0qbrbxab87rdfhcz6jc027-tree-1.8.0/bin
patching script interpreter paths in /nix/store/32iqgmmkwr0qbrbxab87rdfhcz6jc027-tree-1.8.0
/nix/store/32iqgmmkwr0qbrbxab87rdfhcz6jc027-tree-1.8.0
```
