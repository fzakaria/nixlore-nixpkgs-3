From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podofo: patch for compatibility with cmake 3.12
Date: Fri, 31 Aug 2018 11:57:03 +0000
Message-ID: <45857.c417641947@nixpkgs.nixlore.dev>
In-Reply-To: <45857@nixpkgs.nixlore.dev>
References: <45857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45857#issuecomment-417641947
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45857&attempt_id=7fc76a8e-f245-49e5-a391-f73259775a34)

Attempted: podofo

Partial log (click to expand)
```
-- Installing: /nix/store/94zqr62pxfzlcg3m6i0j2hw9jgdqn95b-podofo-0.9.6/share/man/man1/podofopdfinfo.1
-- Installing: /nix/store/94zqr62pxfzlcg3m6i0j2hw9jgdqn95b-podofo-0.9.6/share/man/man1/podofotxt2pdf.1
-- Installing: /nix/store/94zqr62pxfzlcg3m6i0j2hw9jgdqn95b-podofo-0.9.6/share/man/man1/podofotxtextract.1
-- Installing: /nix/store/94zqr62pxfzlcg3m6i0j2hw9jgdqn95b-podofo-0.9.6/share/man/man1/podofouncompress.1
-- Installing: /nix/store/94zqr62pxfzlcg3m6i0j2hw9jgdqn95b-podofo-0.9.6/share/man/man1/podofoxmp.1
post-installation fixup
gzipping man pages under /nix/store/94zqr62pxfzlcg3m6i0j2hw9jgdqn95b-podofo-0.9.6/share/man/
strip is /nix/store/v70c180dagihxqgs2na1iw99ly64syia-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/94zqr62pxfzlcg3m6i0j2hw9jgdqn95b-podofo-0.9.6/lib  /nix/store/94zqr62pxfzlcg3m6i0j2hw9jgdqn95b-podofo-0.9.6/bin
patching script interpreter paths in /nix/store/94zqr62pxfzlcg3m6i0j2hw9jgdqn95b-podofo-0.9.6
```
