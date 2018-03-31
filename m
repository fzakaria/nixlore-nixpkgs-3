From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 8.0.0 -> 8.0.2
Date: Sat, 31 Mar 2018 00:54:15 +0000
Message-ID: <38159.c377653916@nixpkgs.nixlore.dev>
In-Reply-To: <38159@nixpkgs.nixlore.dev>
References: <38159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38159#issuecomment-377653916
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38159&attempt_id=3bd748ff-2c81-47f1-9cb0-74e11705c6cd)

Attempted: qpdf

Partial log (click to expand)
```
if [ -f doc/qpdf-manual.pdf ]; then \
        cp doc/qpdf-manual.pdf /nix/store/c03cz2fjm3i4ciqibjcsq44dcr8xd3iz-qpdf-8.0.2/share/doc/qpdf; \
fi
cp doc/*.1 /nix/store/c03cz2fjm3i4ciqibjcsq44dcr8xd3iz-qpdf-8.0.2/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/c03cz2fjm3i4ciqibjcsq44dcr8xd3iz-qpdf-8.0.2/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/c03cz2fjm3i4ciqibjcsq44dcr8xd3iz-qpdf-8.0.2/lib  /nix/store/c03cz2fjm3i4ciqibjcsq44dcr8xd3iz-qpdf-8.0.2/bin
patching script interpreter paths in /nix/store/c03cz2fjm3i4ciqibjcsq44dcr8xd3iz-qpdf-8.0.2
/nix/store/c03cz2fjm3i4ciqibjcsq44dcr8xd3iz-qpdf-8.0.2
```
