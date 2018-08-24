From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 8.1.0 -> 8.2.1
Date: Fri, 24 Aug 2018 04:43:26 +0000
Message-ID: <45543.c415649330@nixpkgs.nixlore.dev>
In-Reply-To: <45543@nixpkgs.nixlore.dev>
References: <45543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45543#issuecomment-415649330
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45543&attempt_id=1382f763-bd5f-4fd0-83a5-0bbb16adba16)

Attempted: qpdf

Partial log (click to expand)
```
if [ -f doc/qpdf-manual.pdf ]; then \
        cp doc/qpdf-manual.pdf /nix/store/kf0lkhgpxjw3dhafdai3h4k3a91x86n5-qpdf-8.2.1/share/doc/qpdf; \
fi
cp doc/*.1 /nix/store/kf0lkhgpxjw3dhafdai3h4k3a91x86n5-qpdf-8.2.1/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/kf0lkhgpxjw3dhafdai3h4k3a91x86n5-qpdf-8.2.1/share/man/
/nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip is /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip
stripping (with command /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip and flags -S) in /nix/store/kf0lkhgpxjw3dhafdai3h4k3a91x86n5-qpdf-8.2.1/lib  /nix/store/kf0lkhgpxjw3dhafdai3h4k3a91x86n5-qpdf-8.2.1/bin
patching script interpreter paths in /nix/store/kf0lkhgpxjw3dhafdai3h4k3a91x86n5-qpdf-8.2.1
/nix/store/kf0lkhgpxjw3dhafdai3h4k3a91x86n5-qpdf-8.2.1
```
