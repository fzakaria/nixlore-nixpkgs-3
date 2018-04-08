From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmark: 0.27.1 -> 0.28.3
Date: Sun, 08 Apr 2018 01:41:52 +0000
Message-ID: <38585.c379512145@nixpkgs.nixlore.dev>
In-Reply-To: <38585@nixpkgs.nixlore.dev>
References: <38585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38585#issuecomment-379512145
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38585&attempt_id=45acd866-9872-4952-88ec-edef16bbfdb7)

Attempted: cmark

Partial log (click to expand)
```
-- Installing: /nix/store/x4ji0dmrvbpx6mmq5cncy80bhg6zj4wd-cmark-0.28.3/lib/cmake/cmark.cmake
-- Installing: /nix/store/x4ji0dmrvbpx6mmq5cncy80bhg6zj4wd-cmark-0.28.3/lib/cmake/cmark-release.cmake
-- Installing: /nix/store/x4ji0dmrvbpx6mmq5cncy80bhg6zj4wd-cmark-0.28.3/share/man/man1/cmark.1
-- Installing: /nix/store/x4ji0dmrvbpx6mmq5cncy80bhg6zj4wd-cmark-0.28.3/share/man/man3/cmark.3
post-installation fixup
gzipping man pages under /nix/store/x4ji0dmrvbpx6mmq5cncy80bhg6zj4wd-cmark-0.28.3/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/x4ji0dmrvbpx6mmq5cncy80bhg6zj4wd-cmark-0.28.3/lib  /nix/store/x4ji0dmrvbpx6mmq5cncy80bhg6zj4wd-cmark-0.28.3/bin
patching script interpreter paths in /nix/store/x4ji0dmrvbpx6mmq5cncy80bhg6zj4wd-cmark-0.28.3
/nix/store/x4ji0dmrvbpx6mmq5cncy80bhg6zj4wd-cmark-0.28.3
```
