From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: Drop CVE-2018-9918.patch
Date: Fri, 05 Oct 2018 22:29:54 +0000
Message-ID: <47935.c427515671@nixpkgs.nixlore.dev>
In-Reply-To: <47935@nixpkgs.nixlore.dev>
References: <47935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47935#issuecomment-427515671
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47935&attempt_id=75a5d5e6-6340-4c95-85fb-57738973c710)

Attempted: qpdf

Partial log (click to expand)
```
if [ -f doc/qpdf-manual.pdf ]; then \
        cp doc/qpdf-manual.pdf /nix/store/vyzf9xk0c8mx11cd0h5kdys83ryb0dvh-qpdf-8.2.1/share/doc/qpdf; \
fi
cp doc/*.1 /nix/store/vyzf9xk0c8mx11cd0h5kdys83ryb0dvh-qpdf-8.2.1/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/vyzf9xk0c8mx11cd0h5kdys83ryb0dvh-qpdf-8.2.1/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vyzf9xk0c8mx11cd0h5kdys83ryb0dvh-qpdf-8.2.1/lib  /nix/store/vyzf9xk0c8mx11cd0h5kdys83ryb0dvh-qpdf-8.2.1/bin
patching script interpreter paths in /nix/store/vyzf9xk0c8mx11cd0h5kdys83ryb0dvh-qpdf-8.2.1
/nix/store/vyzf9xk0c8mx11cd0h5kdys83ryb0dvh-qpdf-8.2.1
```
